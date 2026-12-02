Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E7A1606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:21:51 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 583A46B063C; Wed,  2 Dec 2026 11:21:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5345D6B063D; Wed,  2 Dec 2026 11:21:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4708C6B063F; Wed,  2 Dec 2026 11:21:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 28EF16B063C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:21:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B826F160398
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:21:49 +0000 (UTC)
X-FDA: 85499559138.15.1D7625E
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0406A140015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:21:47 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796228508;
	b=Ta3M5fpknDEpi4WHTagyjjkq+VxufpKXrDxBo+dKkO/fhCcV6G+k8gZjuO4c7X+rPLGvUk
	Eend5OKa8xGkvT5n+uLbjxG3INc9DJCSlM6t/aqJRrZvbYi7S7iaQaiNVfd+b5c58bwZZT
	lN7v/AhhqZjMmnvAV2WVt1xHsHVpr1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XvFxibEEH1QkjMpzu00nOYoSB3vAZz2NUiPBjgRFviM=;
	b=mIu+jXplDOe47uC5fVG1zdpRdtU8s+54gQFntYUhQbyxC50KElrir5q98mZfaaCQh3Zoou
	jYfLJrTJoOQoTDhJSU6zJT90kcOssQd+lP60/gJExpBkI0wKlOzUdF5Tn4R1Hxg64LzWA9
	uZrnzbboYzMK+Dn6XDfXNnvYqI9yvuo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9884068BFE; Wed,  2 Dec 2026 17:21:44 +0100 (CET)
Date: Wed, 2 Dec 2026 17:21:44 +0100
From: Christoph Hellwig <hch@lst.de>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
	jack@suse.cz, david@kernel.org, axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org,
	jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
	byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
	matthew.brost@intel.com, ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
Message-ID: <20261202162144.GB4653@lst.de>
References: <20261202142513.2951661-1-usama.arif@linux.dev> <20261202142513.2951661-4-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 0406A140015
X-Rspam-User:
X-Stat-Signature: oomrsqpb373qq99jahj86cjhkdpu4n9x
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796228507-545765
X-HE-Meta: U2FsdGVkX1/DE9Rbg9JkWQwmwxis+bYA4HrpVvp6OIpK5B7B3XBxyp2rxFjcRTfYf12U64S2FCD7vRp86qJWZDJ+z5q84HhwNwsdUKejTtLPxiI0Dt7gDZxlU/xEM8PwlfDEfVXIFbPreg0UMIKbay+QD6XitZQ0guHVDnFTVZ5+Oy5Ade0ID7/BtViGlWPy96KTYcNch691nWbJGy0okDF2GYVPfN7Z5byS9C2HuvwFPVJsFnsWgAxgDbiJmk6Vm7PHQc+/NGp9kFp/celkzskWJqt6wpxdwV7IuZTdsQRzGrppLf/lzsBCHau4AXdXgQt4xkOBT1AVBPwFKaavnQGPZZ3xieoiKoXns7cguwmCeXvYdrh4f/bT2b4cKkXHKXMUS0QUsDDwL+CicsQTzMwbUr2ldSdmha6HOKVYEosmP5x+8t6U+9qzoIjBL43JgUbYhXAj9ObV/TLSjx0fAJutAQJCBO2WdFMLZJlqhV6pEirWyirbLyKM5TSZWiSm3omrxH5iI8RlKD8Zt1o9FFZkTVvBukntFoD9tYk8Hx3g9lF/wpNLIdKch3tO5TSbffiqW7LsEXXzVVYIcyx+c1PmBjsyVtKBZyCkf0jUQRia6djQ0aoryXu22AjZ5O4YGWSURtDROHya9OnPTON5/G0i5SIkhgYeU03LXClh3E5rkkMAfPBpBnLeKc5Wcp16qiUiGWF16Odh/Qu7DJMFFKLz64DelI8yZ0QUIs4MajZxoUQ+H2Y1Sc1KVSWf9nW9gFOyDU4FWSg0T4u1im9UVyd58p10AY4a2jRvIuBzhGRgt49cD5LxMJkNi57mTgZ+9EjQXobmTNRjw3gJN8sf+9sGd4UUXkRmNbN/3GoUMyjY+LepPe0ZmvvEzXpVysIcZQ+7N2HKmK+KC7JdTk7G+8BGzk0GZWCjHZbczNaEPoumV7kHR0IZVP4CsPqUu0v+6N8wd0pz9Bl8g2HAhcG
 U8586ame
 ViLLrWxjYAYq9TD1Bq7hC7C7PMlaeqOyypaTo27yGuzwVn6F1wRenJzi03yXGpJ/0xflZF44IWq07bAsmK+FwItBuch45PbxSQyEZHWxIl77jw8gsyz/4JqMjp/DNg6jkTLvS6s1Qzns4BWIXSsvrB7TLo+LAeY4/bU1PZ23UzfuI7+cnSKr7oRs1G2F4fbPQ6wC6NPG4ZsA0iXQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:24:38AM -0800, Usama Arif wrote:
> -	if (in_task() && folio_trylock(folio)) {
> +	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {

I wonder if this should use similar logic to bio_in_atomic().


