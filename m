Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D3CA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H4KIjapI
Received: by kanga.kvack.org (Postfix)
	id 4982A6B05B4; Mon, 14 Dec 2026 14:08:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4496B6B05B5; Mon, 14 Dec 2026 14:08:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35EC66B05B6; Mon, 14 Dec 2026 14:08:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 183396B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:08:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9C6A0A0871
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:08:09 +0000 (UTC)
X-FDA: 85543523898.18.A3AF15A
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf05.hostedemail.com (Postfix) with ESMTP id 67783100011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:08:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=H4KIjapI;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf05.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797275288;
	b=d6HVgvTRqJoPmfY0wZwHlwsQImWsnPaP49yy6aalxQ0S30ZOR/LoMA44BhxTGY47eDHEoH
	9uEBqRe1BMdayWxNj2LQ55XO5ckDDZ6qpx/0QomDqNUG4VpMZC+EadhOfrPMyVr99IFLg+
	SnLHgzgUeIWhw4/294qCI7l/AGlhOrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797275288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2axBCToJnnplnBfjXSu2EnuLf0Li0Jsy3RfZXskCz1I=;
	b=ek24bf+7I13Bt9+W32N2i2SWnXtGE4z+eFOL3hV/8XuYxNqvwtk4kY4JzwNm4C8Go+bieB
	hdlraUNpDAhuXKKBcX4WUpy+pP5jTyOf+2GBSTRYjNYC8DwPLjw+UagMZLgy7Gdt23qvb7
	ncewTbJXbcIlvVDBPe+nR9FZkfM0DXg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=H4KIjapI;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf05.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5BA0840E023B;
	Mon, 14 Dec 2026 19:08:04 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id u_fIhx3u48Gb; Mon, 14 Dec 2026 19:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797275281; bh=2axBCToJnnplnBfjXSu2EnuLf0Li0Jsy3RfZXskCz1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H4KIjapIqFGXCwZR5oQppQJnAL+Rr483L5yiLjrrn/jClVUfhP7mcZftrKFqL/Zzh
	 eyyTdM58VxhYYWsX8P87MV6JnigOi/+/HIjYOMh7JIQN63Z+IBenHHxfYJVAWTFtk/
	 t8V+aPQCLHnghzEKVEnGw0aRPVHNTX+sJuONrvUszRQdgG/0aPLSBVE2QBAvxFpbng
	 h7raiA+WbQHdjEct75MP7aEWDHc/RTzjH1DYAhsqnpOJHYz5eTLoId1SjYWD5Hy4o5
	 Anh4S7qWxXvI+ar5YowtqFQvQRmeCqfw9BPkxbs9B2sIrng9xhZKeYeYvc7yPba/Lf
	 clOaJKf4JxUDuY0i3Ch6uW0DIt82maT90WN1a07ib4m1QX1phExFn8UI/MwcVkPSLO
	 l5gbCD2qN2br2bDpOQy3snwi42/wEMSQUWNXInp1JiTcS3NLEjcmHoc0LHK1hHdEAk
	 /FhYNSeQoQkAOzjMIvlkMKLjSVWzEmAzdvjsB0yjDqxOm3ts2//NzxYm+fvRJXs+rr
	 NexXz3+FIyTFZYuxxxjRRrXXs4ksioNxlphBhJCxES/g1ncIcShgbHK5SLDUe+ZjDt
	 7JNdAM3SzCJ+g+l8PeHVgmi6MXPxusfCWNE9eQ5cQtOWP6p9/PVWOhpGj/gAHXurQr
	 VPu6yPuPGkfZ1UWfuFkmtPIY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5C37F40E0284;
	Mon, 14 Dec 2026 19:07:24 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:07:21 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shiju Jose <shijujose2008@gmail.com>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4gwxhm7eywrn7fqmjabqemb7xns8fg8t
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 67783100011
X-HE-Tag: 1797275287-824750
X-HE-Meta: U2FsdGVkX1+RVR60PVs/gWtiuc7AIFrFqpQUphez0ZMkXOFUs3utcmJvY2Fy4lnyVnvj0LfE/KlNZFa7jiaQskZ7QnXN0WcVczcHWHDWUuEuQSqI0oQ69o8DuGonenLahrdEM1CTtIZpRsO8PZrzRAaNzxLPx5bLjLvHiAOZYz3sa8rwDVjGuq/TaVoCKEMilmo+2r5FBE0agqJJqYnZsdbF9hDzpWUYt/lXgcovKsolQQbQfljTQUfkmSHyVHTzCAqg6JUZjkxbPmYkUrJcEIg/X9EfOm31zzhIiJ1pXfCgIx634KChd9p3F8vYuU93c93BmVn90TsaTMGGA9li722R95SH6rN1szaY/7uBDtDW0XYuHVfWa0XBX2vGosBz+Ql1JVWJXVAX6rv3wkxuJPOe+TiU1CcOYyUQZ+5sY32q93oUauXhbSJefEDO+hVRdVxR4I5JIrVf75Cyscf8D0+qRfxEwKjxBAetvc2ontwTkNm/Ki952KX37HSBqI/a9F/Cnqo5g+XvGAaC103c+qfZsi78ZuTjxmHktWyWJhaaCMvd5FbRcke81yQ4ZsCBxLKJdLEO/AmQDMniA0JdNRXxV1P0FgzgJnffB6vQjTFCRbazWnjcxslPC8SZp1/PNCA1hc/f9wZVAxzUW8CW8zfLFGIbAX8xtlISS0CDyXgqyI3lcE58oEesso1c2xs7jSfNsng33Ivz0sFa1MI/8OzRZ8qBgnrjTIvRpIG6SHQL6w/93gbqOjUXoylEKlywRlAsqWvq4o2fskIAFDJJ2pRvfKFO4mfAI3BdaK3Y9qIQYX7cu9rI02hDSqUhcgAa3yENnVLOLzeNfSJfJaRm1d+0TjNGuuXPr1yqqPBEA6dsu45RNENznKWnKR6chdLdypa2MrNX5O0EAUNkz9lx/fmGBYNKjm80B8SqmMhfnSMr9X4EeTOGNdzms2enL72xuULe8pNVx8B2SE4MxJw
 CyNbwd5S
 Zavm4tTfhvE7LD6VOkG+wyTg6t4KdwuA2jKETk32ZXOrAV7n2wWKQO992OZXSbo0K9eGELmtGinePmEzgYo1p+yWcOTmZJK5K2/5b6+iNwokvgXtL5GxWzRFTOyrVkTP1gFyPiLohDTFvoZTn6zuROeJ8gmWDns4pxGFmYtZaCrmEafL4QW6kBoW4Ar6g2zY7ELQ8DjGjWvyhXXXO/tZHDNHVvC+6mW+anKkoC9X19sAlIj649wFw43if6/gAU7U14+P2CDUWaYVU47EMZ4PdWVlALd5ntZgMp//Ibhb3ryw16INnravyULnm81tKNcCBfU3UABNMJVXCwBhSGzdEaYyKutbsksweSMGyEODXs+lV/5TFynLh49BFflndqiozZmZV3Y5Sw96uXmYNSmi8gdQWNVNZeoCbC6nZbhm+xWFK99uoN1ISwoT7BzgOj4Co/ePry1j4M+oOZPPqnY20IcmFVu3SGQ2EqLPy6vSZ/IuK1dNQvrx1rgzlZWR+DOMsn6/Wsp/PUQBNQBSJUr4IrXSyeOfspm5P/5m+vnQzAJSd/w9socIVAiC1OXg1Wq+nAKejC3BUemUvFTXBE16XsfT+oQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> Sounds overengineered and not really necessary. Lemme take a stab at
> simplifying it.

Ok, first question:

both background and demand scrubbing are initiated from userspace, AFAICT,
either manually or with tools writing into the respective sysfs nodes.

So, how about I rip out that scrubbing monitor thread and all that silly logic
around it and let userspace handle that? Userspace can poll the sysfs nodes,
it will know when demand scrubbing is done and when that is the case, it can
restart background scrubbing. The kernel driver is simply executing commands
and reports status - nothing else.

Any arguments against that but for keeping the ugly logic in the kernel?

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

