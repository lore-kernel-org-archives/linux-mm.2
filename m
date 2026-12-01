Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FB10606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=f6aNjVTf
Received: by kanga.kvack.org (Postfix)
	id 14C766B05B3; Tue,  1 Dec 2026 09:07:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 124D46B05B5; Tue,  1 Dec 2026 09:07:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060E76B05B6; Tue,  1 Dec 2026 09:07:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D42566B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:20 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B6B6FA8E42
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:07:19 +0000 (UTC)
X-FDA: 85495591398.18.25039EB
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7D93EA001D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:07:17 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=f6aNjVTf;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.172 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134037;
	b=wwGl5uMquzmt4Ob+HJp8sxS0P/rQAn4LXW8VW2u82fa16uBqZqwVgj9pqGe00bH+pDAr0V
	wSAMg8x/CAhComihxXcvWi7uPcdevOVNsg5ha7SKmCUvp5EmYwimTw9JaNs2ShmLBXNu7o
	0tQ4grsvBodXCOx1ETk1tqW9+B3OxcI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cqssT+PhfahDmQpev1XUIcvj7Kqm3190QbXwwR8856o=;
	b=sL6CGpazMvRip6QG0233LyJdp09CdzLKfZS84Z5IyHWQx9JloFj8nLysebH/8omfOXZF4Y
	Q+WhoQLsai2kSOV6iBPGTbZ489UL9exFvabFQjsKJffyk6ctd/nwFzQ/+y2tpLs1ftk4Ka
	w9pbnybajDd5+e2rfg7Z5jmesnnl1JI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=f6aNjVTf;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.172 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949664ee41cso1216895985a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796134036; x=1796738836; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cqssT+PhfahDmQpev1XUIcvj7Kqm3190QbXwwR8856o=;
        b=f6aNjVTfj66V+48szySLG8yaGqEz6GpbZCzcPwsUjTN75/mf9ojjvbfqvYnU9wwS3F
         rTM/H+GfyD4Mdzr6FHZ7Ejm6l39ojH0QbNbjSriO2w4SBn/QFxGHddQruzUilNIN2sk3
         P1hJWvdX7b1ISqXy0KrV2vQP8pbo3VAHZXEPZOxdijEq6U9QMghrMptypTGVXaOu9L2A
         rmgiO62xiLEZQzuT0KVwoNiEl86A/e2jVmB7SmIuRZOTJ/XFX+JiKldmFtG56wBleuzw
         GJh9op3ZIWGj3uXIl0cabvz6vpZvuRZ63cK5QyKfR9vPx+/dwQbxkQkDPOA0e5EmTFch
         CEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134036; x=1796738836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cqssT+PhfahDmQpev1XUIcvj7Kqm3190QbXwwR8856o=;
        b=ELzAx8zzk264ieaWlpMuQQRYLdyDY9ke5CrEFvjwC1g4sD0glvxc79KW3YNox6Pt7G
         Bm+LNGCtdbaJZMXzxOcFNlzYegIjBqGyVTgkL2xQoVk4ubbN/1LERO1WdrCo1ZSDOSwN
         0xv/hxtWRIgDlT6GFp3TTSgC02WU1fsHP+YITc51qdG8Rmz4EnNCijgTmopD/TmidKaP
         AOYFAg1rjBGJkFVzdeMM9XuwnCihP9i1Jnas9Zd+FNzIbxS+glSehkOTFFwYFpuMoDNX
         Id3SPhDunj+LkSK7wqW4S1ORJG4keGTaRVRCE6mwWqykySEpDf+VQ14i9qv1SFMBlLGI
         /IXw==
X-Forwarded-Encrypted: i=1; AL+hErHPLosDlyYYVMyD1Bw2f5Zg7sR3grhLWoqPFBMBczfraXJaw/uIb/o4ov8YX06eom+CcHw1W32C3w==@kvack.org
X-Gm-Message-State: APuU4Z+z/Xwwj+ezB9snnuAe/TH64d6JXLvonc6W4boEgxMOVgjpjOAM
	rTIhNTEyJVVRWWe3ONyMph99TMdD/MtRZ34JP+i4VfIjQ5vIc0SJW6DSAw8E0aba9Qw=
X-Gm-Gg: AZFdTZeiZ+mXa12vut9vPqPL+G/2Kpu7Ye+pb0n4HK+DkDYTX510vgX7cGaVMPDciTD
	M+RasvOOkM2nr02JUcC37kRZ3oP1lEkezU2nSK2ZXOMF8J8tvPM5t5Uwp/72vVDoKuxuTumBGxd
	2JN3PMkGq32X8IcncPD1svxMxu6U+hOOh4pVvT0ArEOPLb1BTih8jpmKtY8bEoY7rbM2Hxe4/T4
	7nHH2QCTPTgYI075GWBJdMWLV0b7hlCiyLC+J4iKMe8bFlfYR5iQMsuQHL1qVR9gj/5MmyMEHUD
	ZyDbT9YoFbAh47dc2FOLEfok8efOnrbNBcWi4P0thjQNNCNhiEeTdVK1SEcVaK7oCA92jO9rWqU
	Jr62czy6c3cMeHZp95bHMj6v7AwyZTAyY+vx6zl0gQHxL03q11uMu59i+exa7uxtXt6Amt3lyGm
	8x9SCj3cpdN2EGFI8GCoSN2Lgj6/mXTnFFZC5gWwWudEyg7x0zDsx+eD/HHkYP+urBU8kk2TZqc
	nU2EXpp06FEjsbuQ0G+EzBV4446pHO5fynC08n5eDeZO++XuAJo8rwwHlDSZ0gvtaiF853S2/PH
	bph4
X-Received: by 2002:a05:620a:5411:10b0:94a:4246:d608 with SMTP id af79cd13be357-94a4246d62amr955257385a.15.1796134036476;
        Tue, 01 Dec 2026 06:07:16 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0c18267esm1587245585a.4.2026.12.01.06.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:07:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYOVn-00000000slo-1CdU;
	Tue, 01 Dec 2026 10:07:15 -0400
Date: Tue, 1 Dec 2026 10:07:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Nitin Gote <nitin.r.gote@intel.com>
Cc: intel-xe@lists.freedesktop.org,
	Stanislav Kinsburskii <skinsburskii@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>,
	linux-mm@kvack.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Message-ID: <20261201140715.GG1856591@ziepe.ca>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Stat-Signature: 3qg1trbx9noy1t6yzoe7756eusaiohxn
X-Rspamd-Queue-Id: 7D93EA001D
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796134037-397967
X-HE-Meta: U2FsdGVkX1+zkwZMTi3ZhYJ3jwWt2VdM7C4c6LjyQKICSujRUjPHanH+QZBlERfT9yaBx8H3P1R7plUoI11d+Pr3B+gaCEh3yzgTKJstEIPP+drSS3PfJesYnwzqUA6KdoVRtS01DML0J81VhE0UpOgvOcXpolv0h3uV1MKPJuWAoLyX6i3NyIGF9gWM4VqI0LDkyxIxYkd5lSB1B+QwnL9nEw+ZIDPD1okdhEeigzkyCwgzeywXbbd8R6Wj8+PNIKYH6tdk7cT70XDP4e4q28MKzJzJR3l0AJcHX/VNDfIPlO8iIA2TL3kS/+s/R995rs6w5hiSVjfoSSJuYIeZYoltNc48LfA229CQNNRxsDNH774Vd0+SGPerGUDUTL/kN1Ka8YTzxVzTu7bDcQj0QD6A7IuEnFRMz/S6wdR0vxoQsMs8XSa/gHshX05ICR/rqVlOKtx8EmNCZSk2SiOG0jUAeIAMnTmcwx3MFoXvpIM7BENp/N6gBI33Vt2nRKm3a3P8qyg3CzEph+UbNjIwFWBW6wmJ88Dk6sWUeRVP50BBez5DlzddSheGuADyLOzQl0ymo6YDkmXSpdI772sXSNlslJ04i9/Z5nhqFra2g4T/xOOWXroSON6Ez2mFTMEnSr0c/Mlwv0+Ex5s80GeU13wdVdfSbm/Li95PcN5rlJrKUAANG/M8fBGZTaXplU+grbYWR55LfrgpurRr52Mhc4/h1ZywzKnJ6+9aBZ8OEQhqe83wngZDsu2FsxB+yaG11ANFIsP4yprdX02XXV0JJbmuZeW9W0oO/EVpAUj5CtG1kqOzcsUx3X0nBlnwVjNZ5Sp4Z1LRee0PIW+dkj3p4lV2JgxLD/HI7dgTNj4j8llrNgDPotVd8HTNaooWRvORVmvawcsSODHjfyZmcR610TbrccjEE9QZOw4YwJ4coWkk2BKpDy7yiUjTlA1qAc5EBSNk5r/tVxtCYG3Bf3c
 XMRNN3tE
 mntctr/IRn6tPjCkCVQFSJMhhPdnvtine2OZPDuxrieq0ML5F04kBYdDUdZERugUCSdbrZRyI2Zn/1xpRsNyNCRUebuMmgeQxXAoRhc9LrTtrK5G1DWSyMHEt6V8DcXQfErmrBnJsLAmi3C7m4kkUfSortgp8o0539eED7I/FAPpp3BCqvEzqQi2Op9FbuuPubNNHzWHCOGn+zvMU/LV+0+3XHZ/pm7Cofcw14d3pRZxf+7aSmx4rAK/vrEh3z+2iE5uCDsNHKMR5gPq2F5zY/aL7XIoINe9wzeyYhf2iQO0igBeAhDrB3BrO/J0gGNq3wabQBxUqOwy9epI4/OIImxdrFDJdxjfLAGhirepgI0xudTEchaPEoNnlOWlwPMEWaRtQl63owpCmbq1RMzaZT9iudxSwBas/SgChJTGksgkXEsp3RXZWcV2xB0uCvwfM/TtviCnasB+A9Nf2infVQiTq0fJSb12cJGPtMjzp/Q/8tgm4y4ty4i6RRPQ1XgEcEGflh/APJ2EETYjaLbqyZ59VviJmnw6DRqb9YU7BXenb4tTUKB0FFU5lzdBXH22BlOfNzB3wjL9vtqOSp9voESGxBdxCiDv9kub3ADShSuHM7AdXJBC5+LMc/rT/iyILFCy+f+jWd9GExQA3Lly+DLC+uQRXNrEdZc/jtwy0ELKC+mU00SmZ/HJZ0tdhnRLTKNvWvekdoEwzkzLqFlPM68iQ2iuw5/vGvkC//J7znlG6PtdeBf//x/KlTfzF8eFFyFxj0SsYcpDGjHOBNEEFXQGaWp35Hvu1XtqR148n4r3inmT3BzBmH6MaEUt1uTESjbC/RbVwmF3FbOrVmN/pzvPWjc4hZywuB1eZEyyijtmyue8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> hmm_range_fault_unlocked_timeout() starts its retry deadline before
> mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> before calling hmm_range_fault_locked(). Both calls can sleep for a
> long time if another thread is invalidating or holds mmap_lock for
> write. Today, if that sleep is longer than the timeout, we return
> -EBUSY without even trying the fault, although nothing invalidated
> our range.
> 
> The open-coded loops that the helper replaced only checked the
> deadline after hmm_range_fault() had actually returned -EBUSY,
> so lock waits never consumed the retry budget.
> 
> This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
> one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> notifier waits for a hung job to time out. Another thread repinning
> its own userptr waits behind it for more than
> HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
> 
>   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
>   xe/xe_ioctl-CRITICAL: error: -16 != 0
> 
> Keep the retry timeout, but check it only when hmm_range_fault_locked()
> returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
> collision. This restores the behaviour callers had before the
> conversion, and keeps the deadline reset when a fault drops mmap_lock.
> 
> Assisted-by: LLM
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
> Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> Cc: linux-mm@kvack.org
> Cc: dri-devel@lists.freedesktop.org
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> ---
>  mm/hmm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

Jason

