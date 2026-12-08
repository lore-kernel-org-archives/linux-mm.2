Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4F45606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GhK/WwDs
Received: by kanga.kvack.org (Postfix)
	id E5F676B05B5; Tue,  8 Dec 2026 05:38:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E36396B05B7; Tue,  8 Dec 2026 05:38:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D25416B05B8; Tue,  8 Dec 2026 05:38:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0EE26B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:38:10 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4F5B140C29
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:38:10 +0000 (UTC)
X-FDA: 85520465940.22.35CDB6B
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7AE81180008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:38:07 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="GhK/WwDs";
	spf=pass (imf24.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796726288;
	b=fFh2RAgxkZq9xUvTe8yCCPOVz+zrIajbEC0k5EX1iQ3c9KfKXN5PltGf6mEc6qCETxEnWu
	L2MU7Z60pjca0TQiSqLNdcmpg30N55SDBPF6RuNxK1HZXGxYDN0Yho6qez4uUZ+6R8Tcbt
	vHkirQDpHSBCXzIUEf1dFqnW/XG//vg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796726288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	b=zrID7V8zR9xZTfcwWw5MwYm0QHJanLcOQuzkawkwst9FgeNQS9bO9/LU24L/+qhc/xpQG0
	HkdDWtTEjJ0Olb0nGkN7G4Fef9DLwIvBhkFXst3kiVdNN4aVJxv2RR21dN92Hd6GKSX0qj
	u2yqbB1282XVgupqsoflb1dDcyVazhA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="GhK/WwDs";
	spf=pass (imf24.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S;
	Tue,  8 Dec 2026 10:38:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796726285;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=GhK/WwDs7KLC51wDe6mtDNcNxAHnlvBadzAc43PNIEHMkzs36SRn2ZbS1lYM/MTpa
	 SwiZExndDVCgpkSn+jdOmMAH7AtTM65LpdyeSj104Tcu5mS/FgAEM8fZzQsQuIhlec
	 GKkkQAGAJmTvsgBTKEU9uNAfqky8IJjZlCkAddVQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103804eucas1p1fc011014526369da246585c4adb8b522~vQQlhefIK2523425234eucas1p1-;
	Tue,  8 Dec 2026 10:38:04 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261208103803eusmtip236c0da9d43ae7d910faa4e726168d50e~vQQjz8SJ82613026130eusmtip2c;
	Tue,  8 Dec 2026 10:38:02 +0000 (GMT)
Message-ID: <397762e6-7cb9-4aa7-bc7b-62274c757376@samsung.com>
Date: Tue, 8 Dec 2026 11:38:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: Wandun <chenwandun1@gmail.com>, robh@kernel.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
	pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	baoquan.he@linux.dev, rppt@kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261208103804eucas1p1fc011014526369da246585c4adb8b522
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
X-EPHeader: CA
X-CMS-RootMailID: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
	<20261208024932.2843062-8-chenwandun1@gmail.com>
	<CGME20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0@eucas1p1.samsung.com>
	<06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
X-Stat-Signature: k6tjtky1jch9zxjeipyh34aegseewu45
X-Rspam-User:
X-Rspamd-Queue-Id: 7AE81180008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796726287-4866
X-HE-Meta: U2FsdGVkX1+ZIORZjmdHF33txCb8xZxyhf8EczEknQFVWy7vqJqatNV08ry3yf+pwvt1BQDgnbu6omP//FGedi9jDzmJTzzvDjxekOIeZLDsITR/FObbl6qfKLmeMGQ+OQ8Z5pqpDfIuKntWhaxzktAkGSxwbDpMcvyp50QoYHjU4f1vEo0ydnRev4v1wH/b3TAELw1zRBx4XutHiLR2bhgJ+zHTooyrtqFvjqOjrxt0VrEDltQIRyTJzwuuqetsfJIwioONSV6ww1AWPJBkbKbQOnr2Dckl0rsdEp1q9QZvnkIp8FUS7PuY+LrGRKyqkCYGAgfM0jhOGsSFO7SLLeRrEXovldm/ZnFZwUuBzrAyO+EfwROK0wiQh/Xv7+KvMeUFKn9/8J7hZBBHM0//aiVCfyVUtNkW7vN3Pz/qzP8tlzLRNL2EuAl6wK2xf+dEO/NckFzbsga+zDRlBNb+Cx+MHIJGzqOOYxR+UMyfZqCepkc2tjHueeB81B1/f0fsoK/01yTo4kk893CObBW6mE62kA1uBM5w6VbsJFf+Uayy1s9DOrr3NEq/pnaozWZiTKUXghJPEIvT4+MNp43O3I3PcDDNITIuSpv38B0NMmMxVhNgcX6ZziNMRvBDYTp6vRU7k/JhqZD9LeunvBthO47I9cDMyq1Ji+oNMH59DJwHH6E0ySJcWsdiI7VaOL+Q1E33ali1RRwOrV9+PMQyvneyRdJxf1NDv8z4Yh8H5YOzChyupj1vg0lW+U+tfdYHpgvigjY6QlYZkyeUvLx/mMJkRQQfPQ2pYtL3SVRc1ToGSURmDWr8uMwMuUa2eBrgH4uMwk9qqkcRTFYd+tKB1humrRx4W0nbHiZ2del121cFVLvTDU+deIjx4G7mNiR2aoJsvPcXJ2qblWYXW8b0Ae7rTLq9NzoJ0gTBnoFOmFhJ0XsITaqwQ56/T3yy7bgBPP7Yy/V5cyO04ggozrM
 cGgJI/V6
 1NjiaZDovUzepFMxzz2x++j+J9aBVhiPTyFSh+uPRtO6kKevQC9JzC0pEhcH9zrikqh13ye0Eq0W3pwmf9/mFxBLQ9viTApPF09lc9fsjWceDM+CijuHn+tAJtvtxRq7Gy/QPNK9v0OdzpNM0TK4c+CDE/5YqSB79YebWx6acdIlNz7PFhMQQrwfoaUZjhVlqAp3gBPpcxkyT0YavQZvMOtEXLBIgSb8ZmmjKAXnSzMcTPVRruQk14Pz30k+Wgh/PssomRuTz1wJJO3U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 03:59, Wandun wrote:
> On 12/8/26 10:49, Wandun Chen wrote:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
>> kdump can omit them from the vmcore.
>>
>> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
>> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
>> ELF headers do not pay the cost of splitting memblock.memory entries
>> at NODUMP boundaries.
>>
>> Mark the regions from an early initcall, after iomem resource
>> registration, KASAN initialization, and arm64 pKVM setup have
>> completed. This addresses the boot-time issues reported in [1].
>>
>> The main reason to use early_initcall() instead of any other initcalls
>> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
>> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
>> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
>> as early as possible in the initcall sequence.
> Hi Rob, Marek,
>
> This patch was reworked since the version you reviewed: the marking
> now runs from an early_initcall instead of unflatten_device_tree().
> I dropped your Reviewed-by and Acked-by accordingly, could you take
> another look when you get a chance?

It's fine from of_reserved_mem perspective.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


