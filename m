Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3761606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cw3dqHYO
Received: by kanga.kvack.org (Postfix)
	id D00976B05D8; Wed,  2 Dec 2026 12:50:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD8AA6B0636; Wed,  2 Dec 2026 12:50:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C16206B063A; Wed,  2 Dec 2026 12:50:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A55996B05D8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:50:56 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 34256803EE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:50:56 +0000 (UTC)
X-FDA: 85499783712.08.CD6ABD0
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	by imf24.hostedemail.com (Postfix) with ESMTP id DAD1B180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:50:53 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Cw3dqHYO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.207 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233854;
	b=XNehxTJoW0ACFZ+Pj999/WaT9y+xRKpCwv4zonKVNcxU0Zmy9HOCdXzoGoFMN7CRpyvGqW
	oU/lJiO3WezNkZlafTQVgLEDJhflQ/VqWbFjGcJmRdu+aTqtNPxz7F8rMGKIbSiWdefpc5
	mI3yjnmHCUqR2BUKZrE12ciRrBw3qxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sdMCfJjGQWTE/JQzJ4FnEGrNWVc/e3Hh6V63QQhJdNw=;
	b=jat0LyhHK0Ctf9nl5d7ptrLZc0dZOI+KwsY4kpaIfyMw9LUTcKZ/G8Ra88ue57nAKS4IE9
	OuJ3T1wURkdzeN915RXHsgaxQkXhmtq89SJ4fhnrJcpyyfdGPlClCloKXORJZIjyZE88gF
	qyri1yZI32gwfM3mUnY8bQXJk7fj4gk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Cw3dqHYO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.207 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=HuB+UQUheMCLRULcFqTTzhzMpZcmK4pvi87hkQ491qU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796233852; v=1; x=1796838652;
 b=Cw3dqHYOlqdfPrGpSHNcQxl4XbOe1OkpOjzgG6ckhbpSyZJAedyRzPqFRcHRfLok58xuygIn
 jYO8fC5gXYKb1lnPShLhfCOqM+pahVaLeCF0mgVqFp8tC/CFMsYJnpxOtPr7gDvIRUO1iyiQQYi
 3u2YJ4mpZ1DGlM9d4GPN89CU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 049d7c3ff86b7275;
	Wed, 02 Dec 2026 17:50:31 +0000
X-Mizu-Trace-ID: 049d7c3ff86b7275
X-Migadu-Flow: FLOW_OUT
Message-ID: <47d8ddd1-7056-4707-9522-21cb70c99c40@linux.dev>
Date: Wed, 2 Dec 2026 17:50:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
To: Christoph Hellwig <hch@lst.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, hannes@cmpxchg.org,
 jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
 ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
 bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
 <20261202162144.GB4653@lst.de>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202162144.GB4653@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: poi8puq5dfggoyuq1kzh35x741gcmgnh
X-Rspamd-Queue-Id: DAD1B180005
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796233853-714303
X-HE-Meta: U2FsdGVkX1+GbDphO3R+ZuYmEqAmkup9eq6+JcwgagsCmfP9DJxv1qaB7/jZJpJ9jIQUTm+96g3TorM8NFvS0C3Go/ezpfMv5zae8vBJNpmThpHQuQeL260H2PsBbzrAbTRgOacrDuiZM/7PC6isXzgsesIkAhewANLKFfcQIuDWYw4Wh3vQQ1xLjIy5/5heET+6ELf21bRz7E/+owK/ZEl68b5w03GTVvycggRDLIj0f3GJU9vawkBRo5DHTCciQ17veoU9Vy41J57zaC9akZNb4vZ2np75Lc7pZv6x9mlIiBreNql3BpO4z/s2r5ecqGhu9Eefii9m7U5EeOD8+EMXmlkY+u4yexgF8/5RRcKA1xmTY18A4TvD+rMjzbI8Yw1OkoKzajKGKhGSdGNECsBpRz7y5WoFmeeOUB4xC+xW5+ytn+etLm0YqFJTx6O4+uvE0qHrtuchwKIU89JJM+olFUkx067mkVOQ1Kq8jl/c9KiMLPfmpjQCKgvf17tTb0soQ2XMbTfxuK3dcl8Ovv27G72eYE5jMipse0dNuCr6G30CsB9HFmFepeCUHbWnlDd7TvJyq8TIS1VJDq97k9M5XrfGXc/BOFonN+7pG7lqi6WxBbeeKhLrJ8uRJv8QA1rZe36imICDUg1SqyD9Xm+jwDwonlLX5MdfFd4HMznrJTJVse2CadTQ0Y0YO7bT/pfZ1/oGQuUiZoOtgf1u+8DfM9DcgMlGms5omyorHSE2qpZlr4e0F1fnQHn8G0hcN/fZStfUgCxuIxhsfnPNVsgoG5uVIx0v9Q/c7uvi3jd+1A+HmzeW2Ize0AZOqVhENY5XXTDrMMBAPNYGO8CXngHnXwWOqvltZzmXEknOtdE1IgXVDZ11QpsbCwDowhWHJSwHk3KyH8u1Ls/aqhY1nJOAnEi9Ryy2nISYbGrf95vI+U3SpMOlq5mhx8a1Cz14VSrkTsJoUlgPuwDXkln
 Hi/euYWs
 fW1ZHccrsQbubedoSIjK0L3FkFQGLteizg2Bza5YWWeWTF5ZFV4yuLzK3hbuSla8p3ckc6ZfdghYjeyfmx3S4ne6CRd2b2asvumbVvWA4FCulnbRrcKdIFrcK1Gp7pJyzPFRZFIiikTJnGOXlHm4njnueCGjy989P5qZ/l863FQKd6IaMIiYWC57Li0kGKgJwPr0seZiG58z6MmGBvLiXu/aBdlC6HZeSnf+ZNvUW+kM/VwD5XO+w3ozosuEj7M8gAcwATI0eCaKFjDwY6G1IsKKWUQ2Dj+rT9UL0jSNhMbQvQBQOFv96ze8mv48Q9v/bEtz3UgxBwkk8V4Zz59ABo3SAQGZ3+jyRYr3l4f1xEl+9YEv1tpu8PzzegKzPFJWV2WmMUqbp2IKCW8GK1JgR42uzcGULwiYwHx31pIkfypwonr3TPwwcKm2JPVGbvvjghfo4HKJniCX9YwDb6f+rHL1v4xLt1vznbKxB+sMP0k17uXb710u/RoBIgW85JYGpCyAEGaUOtDoDC75L6ptpLO7QevWewpAyaGdmVIJNF4F46QIJpek/tvgJnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02/12/2026 08:21, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 06:24:38AM -0800, Usama Arif wrote:
>> -	if (in_task() && folio_trylock(folio)) {
>> +	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
> 
> I wonder if this should use similar logic to bio_in_atomic().

I don't think it fits here. bio_in_atomic() answers whether the
completion may sleep, and says yes whenever it can't tell, which is
the safe default for deciding to defer. The drop doesn't sleep: dirty
folios are skipped, mapped ones are kept, and filemap_release_folio()
gets no gfp flags. It only needs task context with interrupts on,
because folio_unmap_invalidate() takes the i_pages lock with
xa_lock_irq(), so preemption being disabled doesn't matter.

Copying bio_in_atomic() would also stop the drop entirely without
CONFIG_PREEMPT_COUNT, which is still possible with ARCH_NO_PREEMPT:
there it returns true even in the workqueue that BIO_COMPLETE_IN_TASK
completes from, so RWF_DONTCACHE writes would never be dropped.


