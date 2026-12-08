Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41935606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hciCPRUP
Received: by kanga.kvack.org (Postfix)
	id 53DA66B05B1; Mon,  7 Dec 2026 20:31:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EE396B05B2; Mon,  7 Dec 2026 20:31:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 403A26B05B3; Mon,  7 Dec 2026 20:31:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1A48E6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:31:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7C285120B50
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:31:53 +0000 (UTC)
X-FDA: 85519089306.26.BAACECB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id DD1D5140006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:31:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hciCPRUP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796693512;
	b=c4E9Kfgw12EwbRjOxiT+5x7DjWal85dSqvfGoAWsxeScxGKtvWcdQacIlqWBerm3eM0nXo
	4OVzkZ4zecMAxuvgE7x+81BT433hSpaflhtF8CmytRQ3FjIMNFhHjYX3g+jSC7vZwpbd1n
	nLbY5oIT0IzXnkvHcZGuQ/a7k5GvPvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796693512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Ryahh6qkR2JHURUN4QMndxTK59Y2fNbiPHSJNpz8Vg=;
	b=PqbIcODfjLvhNUeCP5iBfhstQNUvjspwtCKzx2FkjKbPSF1pjdzLaK9bnZoranyeiueKwZ
	dqrdSgWrJ+XhVhecjRsAFrlUIaTzbufRQYjrofrwIxS2OGqCa193xU+80/t3ycix67jse5
	OtFlWKHRrIJ3+wown3qFmD6CFFK013E=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hciCPRUP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EB8E43C40;
	Tue,  8 Dec 2026 01:31:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0B51F0092B;
	Tue,  8 Dec 2026 01:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693510;
	bh=+Ryahh6qkR2JHURUN4QMndxTK59Y2fNbiPHSJNpz8Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hciCPRUPSmXCv7oxJpUk3OFZ+4FFPJ9zBcgTQiE5ZM5JrLdwLPLcokXrWxl5QlJUJ
	 m39r2PS/s3Q0GoVdR3DEOqzODgZhqQ6IytbzzCRBV7CmeVapfDQ4K7qXrGkWY40dDG
	 jbgP7nI5OuBu1J9i2UrzTfOGH3DclXSrwzfdmTXky7nyJnY29mP25nikT4GEwI5XmU
	 olVhPmBlOUWHkcRvfhLXCB4+kBOFJD76I7SosxODaD6WovP8+g+4We4G0HZUb/Di9N
	 c/3HZEXD/oL1zBVHG3vVhuq+TJDosgJqpSaxw4D3Em4WEkFBnp0QvxB5AD0E2IwXoe
	 AYTGp2NL7TYBw==
From: SJ Park <sj@kernel.org>
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: SJ Park <sj@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	kernel-dev@igalia.com
Subject: Re: [PATCH] mm: drop oom label in do_anonymous_page
Date: Mon,  7 Dec 2026 17:31:43 -0800
Message-ID: <20261208013143.93808-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: uxzje14imqcdjgtr6ui65i9cr894e4pk
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DD1D5140006
X-HE-Tag: 1796693511-379987
X-HE-Meta: U2FsdGVkX19LvNDCM8bLpX6ejJKmyidXFsj7wW9ar7AN7pcU2zlbWY5FzQmCMxcpav4xwWHNbN9OzKUEltpBEn2cwd9IR0TVLdfWpqmurs39yif0ixzQbQaSWAuQchQUy+Vtb9KOWYLfYW+9M25ouJJ54UY5s0ZqCAqxwtUwr2GUIZUgMFIlkRCg7t5witQz4XQjU493PpZznUYEXLwDMOs5hGx3k84xVwngmcQV9g+YxvqjnhY5snfPnZPvckHbb47cm/oApLknnWppaOgAcws4zc5gGeCAsc+/kiDnFwdI+BWIGjbmA3qh2eIXXowfl38oh9oEgu+9nDeN8C1z5INzSMnB/TKh4rNJdznSz+0MpnojLsTGicZyhuGaVPzKU74/aCV2LbqAL+GO7MYzJ3nP3Wyp8P7dh6/L2tR+EkrXHXBJNXgmD5jmexmDSbKSIyAdCzF8JdyJhUUieZtCIuHAGz4yO7PPOjPf2ZM4HuELUr68GdAJ5mk2zQZnkatMz7er2HAy/J4vILZChqN6qJkUm5+RbnfNIQx46uvpSyz6nqVHPjtO3/dyKCP8qPUnZ/QBJsH9xW62gypFt0WEPghq7q0pnMbS9mQdfcBlzKsYeVm74X8rltwG33aiA263c6oWs6y35g9bY8gu0GTItsAY9EvXioOYlXCaVDORcwLOOvLgGKknl7cnspeNPN1sx4YDcUh1m4jUVgikrKLUPeacNhEf8McQjLxvHvj++KdsEtd6OoH48f7/Apo9QucFBvtsVfhaKXES5lBdnia6aphfxbRYAN8YrdSA5ZYTl3U8+fIdshWopNhpx1WlNe02wRJ1DitqGraqOjkrGG3BRt6EVbT0qfZXxplwO3+Z11WWrz1wLQU4mWlD3Ham1rWxvPbWLptjrtgIaY4kEO/ausbmeMNYPNlqqDAGr8y0Pgf+jELbcCGI6vtkuNJK4r53Xv+2eeQt+mE1rmfgrVS
 QDwmoKf1
 fiQoNaDGgi9ruZsqCsTzphrSrI3aFqbilHXQM1nF0zpSOhbGXWxwJUSqN+2wB8UuRYYsOeT7QcYcZwUaNMkzoxT7upjw023Zck5ZiXisxSoCJBZvAy5issoAC6v9kG51Pj9TCoUG8ZEd2h8ele013LwqZvzgTAP0UQzPjDK1ccSR7lS8ghHjZumgdv78uMYTzDsy+MqRLAHHVNx34txFNnevHaiB2ALAfAP6wCz6IN0sDr8V/fVvruNTQnpOqfRglX6gNfuw43URW1sdOvj/rqIXneYbX5YahO+Au8kPItmUlm0uOiUcm2k7EG+Buo+0Tf7lT8zx/ke8ApKVFXAnKuVxVjTtdAmmk2eZEUJOM9B8vnuCciQKr0KvfVJJrxKVru/GkQ+ZAYWotTNIClt1fD7F+eKXwKJYiSzLA9tVpV6v9MEEgCxANKLdIQOXYYyWMgbcG+wk6GV63bIoZ2RXTto1G/eSKeeJFR9A506CvkvQodqWhDSwALejfWNI1KlHdPtihWQfe/lq7hm2U2x9X8zyYkvyxlF18CtYMSKgPEywCa+1NQdyAGbrKbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 07:31:57 -0300 Thadeu Lima de Souza Cascardo <cascardo@igalia.com> wrote:

> Commit 085ff35e7636 ("mm: memory: move mem_cgroup_charge() into
> alloc_anon_folio()") dropped the preceding oom_free_page label, so there
> is nothing that continues into the oom label anymore.
> 
> Commit a373baed5a9d ("mm: delay the check for a NULL anon_vma") dropped
> the other user of the oom label.
> 
> So simply return VM_FAULT_OOM directly, instead of jumping to a label to
> do it.
> 
> No functional change intended, disassembled code is the same.

Looks correct to me.

> 
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

