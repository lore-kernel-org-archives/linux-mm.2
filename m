Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0855C606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vkRbZTMH
Received: by kanga.kvack.org (Postfix)
	id E306D6B00EF; Wed,  2 Dec 2026 21:58:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E08AB6B05B1; Wed,  2 Dec 2026 21:58:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF7746B05B2; Wed,  2 Dec 2026 21:58:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A00426B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 266D71C3D8E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:26 +0000 (UTC)
X-FDA: 85501163412.09.C7B4785
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 34C1520002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vkRbZTMH;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796266703;
	b=jNsUZIiYtqSPG0hCIHXCDZ1TVDEj6UhkJSAesoGZAcQoU+rqJAyOC6QCYOkj4g7tT0pDrv
	58mIIqoOrDaYa5cH/eZKvBcOKWA2oZ9erLUQ9WccMYJPfTfCQbnA/6AaCk0e210Rf+yJG4
	EObE9n/2FmhIP08ShbeJzC9i3x/e/vo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796266703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WpWoiqM1sQaKmawupr4t61Op49rdqjR2+ecyls6gY7s=;
	b=DTxRbPui0njdrryhS3tySmXd0RQ8NDASPb++bSutrIUW5Frx6dQC3tNhCYb15AA5r2YL+b
	2U3tUSGrY28Aa6Z699k3Us29hKXkOxkOCfxi0ROaAPpXX+eJ/KiqPndh4T7QDI4X5Huim9
	y6oKtwwtZUm/RhvutHt9uUCqJHtbpzc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vkRbZTMH;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b595601695so65739537b3.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266702; x=1796871502; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpWoiqM1sQaKmawupr4t61Op49rdqjR2+ecyls6gY7s=;
        b=vkRbZTMHmYQDZxssTNFcxigi8GlCqBx3IE4GKbZJervYFGbQtWYf20ppXzkzDLk54g
         WS0b2GPEZxkzUl+hgLZRc/oPoib9MoePljSrIrc9TXqwNRo9mfZPTp3q4Yvhju7Yq85c
         MQiW7Qx7tVgo0NKDGqKEw9o1InxaD4EHp2thg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266702; x=1796871502;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpWoiqM1sQaKmawupr4t61Op49rdqjR2+ecyls6gY7s=;
        b=uuCKwrfcnu7G4Upt/NOAMgsIguGBFcwokNHtuceiIzxocW9OYrMkp19EEOm7c8Uhon
         oGmDDFP+pgBl7+/AUSIr3pn6r5TzADJxTAWKmEu9QiaJ6u7ZEwSmuDP+nLDy0bUWNprA
         8xwC4i9Y2Cr8TamzdmSYjqYzsw7Kn72GOEZlYGWD/itrKv0CphaV+IMdsrl0ZpC9W1q8
         qUggEFaxsFEcTn0NcTdvAgBWn3iFPAKkbVOap74ZSzM2m8hrWYGRPSWNItcWIJkEUS1J
         U+mBVdI8rSrQQ4KAqLxeakU3TBaChOMPIlVuNg5d75s775tR1SV0Y/as1qM1ksQZMUOO
         vmyw==
X-Forwarded-Encrypted: i=1; AL+hErGQh+nA1gib8VddVkig5io+C2zFKDFoCyMP2vWbze8JrbNfFkyQK31cl4a7t7AJYhk/k+FZx4h/tg==@kvack.org
X-Gm-Message-State: APuU4Z9HMP/01sJks1TN5NwpU0kCRjBpSv5mZu7WB4ptG+ia+WynvmgQ
	Oez6t26ZcksrwbJwID21mkNdhm8B1o+AAX2aItH+nY+OGSHXXHqDxu7wjtnK5ikkQhE=
X-Gm-Gg: AZFdTZdzXxuZmHt1znjdh4imrnpqE2JKlAKsYY/NMipQC6AWfCiAZrnMN1A4elDgpGE
	d7ffIrwGGqKWedUbVuh3V5nemOWjbq8tHp2g5Fu6EV9/Ruf+x5Aqkud4hDZtcWaiEM7LFvsngZE
	JTMxcu6N+y+0KGzw++nseN8Td/0u1LH3KWG9Ui/9gKkAyLK8JFopcETsl1XEbi6KjMdDVP4kMMR
	g7vOmSNFPLlPzesukSxNhEe/bhuDL0CRU0uXLYNgFJw3oMD9iikTn32cfVfWa3FKWjPlEHSuYds
	dSVnyTIgxhhcWInxfPd8RpiMUqB3n0CoalJ7knvQToRO2y0kuVTAsK7g9A5xxjnmhlEQZ9X+hzy
	8qXm5BFbm7EH1iyeNqauACUz3USaHY2HJhTJkIHz8YIHe5lci5kJZ6GawtqXItP20FDbWUbH7qh
	C/cYiLbxRta5dq9FkM3H52nGYey4VskHn6dY9q38pk0DulISJK3kKu2hqfdnH7byCh2Eq2yXFeg
	/GOm1hnb5Acv1on9dFoHna8AWV1Ecke0Ov3Y0o2sy9QKWoyaxZcyz1aDXROPpT+kwErGqGeqqAI
	DFjnYfec7J2PEjI7ODcDxom4TJa1i/M0LFlR2iumDHcWxFGFAZHawsjHcQnEFJgSG8Datq3dQ/i
	ezUvH9z2yLSTk93yObIskTckZilYtNk+G0Cp83uXtSONj0KMMTD6ihP8rnylpVC1YO6NeBL5vL1
	LtjaBqLWDHBME62eyWaQuWmpCseVuB/lc/KjKWa4hYQQdkWMIG9IscpoJQYEGuc8Xd5TDCtbOqA
	epp/UvaE79Gy4Wy9mDn4fc=
X-Received: by 2002:a05:690c:3745:b0:8b3:7f47:8ad4 with SMTP id 00721157ae682-8b5204b50f5mr150462197b3.41.1796266702220;
        Wed, 02 Dec 2026 18:58:22 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52036d72csm164535387b3.45.2026.12.02.18.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:21 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:18 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: handle failures to reserve preserved memory
In-Reply-To: <aw__6WRiKa_bS8j2@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<aw__6WRiKa_bS8j2@kernel.org>
Message-ID: <axDaypwkJOzTjqxY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 568y1kdi1pq16uy9j94w8458xb8huzy4
X-Rspamd-Queue-Id: 34C1520002
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796266703-103331
X-HE-Meta: U2FsdGVkX18Yb8MI6gb7NvwjfZCQMJTpYvWbS3vKmpAVL72EM8JtBOnXI8vZGLt1z/Ppzd/srV9Bh7s6/WcStKjpSEYZVSBLgvCyDfMYy7/lSufCmwcYYU3pI1418WTQDMtnQUzLSfFPMBtx9rG6gXJJYGA3e1bzXGRdNzg/gBfSugG2y6p4jeG1LYqkTxlqCXN3o3jxbVkHqOoRXYhtePWSj/Etj+Ep9D+IJKmQ3jZt9/ek4sBtfv0F/y8HiNigMDAgfafZVuRWjasTNnXwqZD8D9845tlzbWxKA243LikkAjlI6LUQ67aZEI0NWZYXw/Vt4lf2R5O1FLBlnYL4qNS6QQmyGcCk/ugYjB1E9oTvcEcb7dz+yqhLfc+EW5lNLISktVWVcbl1RvDOMOJVBLzZDHxk1H7812r6ybQ2Av26SDBDv1FyEhQWtpt2CTEG7Jv/BGr7qEYxmOP2onGxAiDVHsbZ+x01+9ylc4XyUFzqo2nhcNbD1UrmllUNxjqxMWE2/yMx7rwAvAKXkdoSO6fkL10jNSyuw2tIdmvHrcggFM4mWda+DepuCnTvaXY3le8+uR2lTUIoM2fVp1KBrFQlhPEXZts09z0N9R11b+OzFg7THjz9csJopan1gLifpextps2rxW45uBSPc2GorPZMTHv4DRUvKRB0rURvn2/4ywsYC0LHjpp0fz0QKPZwPFi6xQa0mYiB3XqtZlal8ZuSmjiO5P/y/zwp8fZD1tWelLivnEqhUo9upuGeyRR/i+TWu6WJ31I4ZViLGQbRGaCBiWs3j/saPvcFggiUQ8oKvRC6xgULrTldbaNs9dPpn28Dt5Ong9oLBaSP6eguvrsHwCfurVfdzbN9+maMisZUZ++u0WyVM49QJ3sb3zU7nvztzUBWDWAHGSBOZvv0LXLlxPJB79ljAUuxD0juruYu461ezGQeaWB5AliegWGmqFJdMTrv6cRzfr3VcQz
 Nf/3NaaU
 ril3ed2gMXT4XOKLYsJgtBjEMCd0pqRwXsAZWVTWv2w1WGPcjBxVPuZh9Jj5rIKabgVF7wosZKIEYR+Nxl9wScdx1G8oGpR4XVwTjxTQj3QIIVX1OoLDF0vrxf72Fuxa3E11hpuHDTse+GaGBfg5w6wEbawb0ph++dQdCB4m908pLCYeJOxBrmzLmqF4pB2AbEr2v7fewpVg1/xhnSIpgsTg9wtDBS81xP1e4QrTZI1NuRG6q5CbpWEeOtJDH/bSRg0t0CCkrjdaLcnTcQXrMfyxwMZI3NIBoMDINUZ8lPl5J3E6510fqL/jr1iYGVm9yZ2vuo+pwgliPMxytM5sFPHewx18w1Sc8OLyOmQOGgxSm8UGUCrFcwOonjDyOGk4E73eqiFkXYqr9m8v3Rh8Zwr87Z/cM8voH/tc5ubFPKjspHNpi/dLQ9h5WjeGAaiOx120iJEfMC723+BhaOW3vzfPVkgP0ZNIdMoF7YRLhzPAPSVMu3CfNe1MAhsCe7kIfcJcjKBL3XWkdPukhad0n0FkPke4NUNcSgPabDMUy1oqaPA3ExlV4mqK7WVBI4vkaVZTIQIkwd8MovcsqUBUnUbxPPENTlPb/LrS6+u0E+SRg/joPyb3BYEbcOMjxu4zPWHzd5TA8fXD8UwU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>If memblock_reserve() fails we are in a very unhappy place.
>Do you think we really should worry about KHO state when we won't pass
>through mm_core_init() anyway?

I am not an expert in memblock for sure, but as far as I can see the
following can happen reasonably:

1. The memory map is allocated in mm_core_init_early(), so the walk has
   its memory already.
2. kho_memory_init() is the last thing before memblock_free_all(), so
   nothing between the walk and memblock_free_all() allocates from
   memblock.
3. memblock_free_all() may have to grow the reserved array itself, but it
   stops restricting allocations to bootmem before it does. Once it has
   run, the kernel has plenty to work with, including whatever the walk
   failed to reserve.

Or am I missing something?

I've now also managed to hit this without forcing the failure. I
preserved a memfd whose 140000 pages are interleaved with another
file's, so that each page is a range of its own, and used reserve_mem=
to fill most of the next kernel's bootmem. Without the series, that
kernel logs

    memblock: Failed to double reserved array from 131072 to 262144 entries !

for each range it can no longer reserve, and then boots to userspace as
usual. Retrieving the memfd there fails with -EIO, with
kho_restore_page() warning that the magic is gone. With the series, it
logs the failure once, drops the handover and boots.

It's still unlikely, since it needs badly fragmented preserved memory
and a bootmem that's close to full, although it will get easier to hit
if we manage to shrink bootmem. But the kernel doesn't die when it
happens. It carries on with preserved memory in the page allocator, so
I think it's worth handling, but please do tell me if there's context
I'm missing here.

Thanks,

Chris

