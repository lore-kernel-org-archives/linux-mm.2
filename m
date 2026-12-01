Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96DE8606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lx47CJPA
Received: by kanga.kvack.org (Postfix)
	id BB71A6B05B2; Mon, 30 Nov 2026 19:40:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B673E6B05B3; Mon, 30 Nov 2026 19:40:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A565F6B05B4; Mon, 30 Nov 2026 19:40:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 445756B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:40:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BAF18C0CA1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:40:31 +0000 (UTC)
X-FDA: 85493558262.20.A50AB67
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf12.hostedemail.com (Postfix) with ESMTP id CF1134000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:40:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.s=20260707 header.b=Lx47CJPA;
	dmarc=none;
	spf=none (imf12.hostedemail.com: domain of osandov@osandov.com has no SPF policy when checking 209.85.215.173) smtp.mailfrom=osandov@osandov.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796085630;
	b=UCOaGSUM/hF2c4mYHJMMhUNF+j9keILezhAbYMyfmy6HO+69YqjxF6U/G2tStPo6I+iaL1
	XWtZROV61hsMqntKNk7C5w0PKuy89/hXYMOWJ5776ucmrSZ2hLw4ro4dCx85l02oan7hNK
	sTMRRceolB44ux3jW/fauOaQmaWHAUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796085630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
	b=wDl57M3205vNEhkpWzfSFzhNiF0Sh1Uj+d1WTBFGWohyowfrg8GXVoS0xxvQl/n9rXDNi1
	SfLaW1v8HhmhNebuZ2J6VOCjanSQYhpaYFVx9rukpHMi3Y1PAUYeMLuxZXXo1SLUYiCFU2
	FIwX2H71XENBoWoJRHKad5WBRgi1yhY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.s=20260707 header.b=Lx47CJPA;
	dmarc=none;
	spf=none (imf12.hostedemail.com: domain of osandov@osandov.com has no SPF policy when checking 209.85.215.173) smtp.mailfrom=osandov@osandov.com
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde60d879e4so555749a12.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796085628; x=1796690428; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=Lx47CJPAux+a1bU6KuvtzajUlSNgRWwAdA0gWSLyDsV5ZjZH0JGY1sqxZVWcub6bNT
         7JTJv0mDZ9wY6yQWyyKxbhCGvkCOh+keCZ8/LkO5WB9Hy7Tm0B1LkOA7PRKM8Un/f4Dh
         h9UWx49UubEB48lZ+7uD9PIorv3+HaRNafXRtm4fwn+kksLvmN98UJiol4uVubpCIQ/r
         j3AgmxWA+RjlhBiSym30Ebsdnmdgoo2v1fnh5nDAVxBqWZO7WjpaPqyhQ11YrfRdrmRs
         u26bSoEcsJeNoJuL2Dk19kc0avg4PBYswD4VqkTdsCOqYN+ykVTM9RgLn2h36wINQeOD
         x2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085628; x=1796690428;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=zNup1Q/gLcMzYaRzjzfkjobi3sRmtaYsTGDqpuOJrUCpv9Kzsr/1VbUIyyV/a1Hsmw
         IkZcMAw3P+ny8actqPlHyavK8okC6gE3TCpBJexI/z3/95TXsun86tRYhfCqg3Jf8F7N
         J+4zjWkNRewXh4VAlRltRlvWKTlMpj5lNFzri5QPhom86mzhKPXWR97xZYhnzec96wzf
         YG6tUa6K1iBUvcA/W89v//kRklcUua16hkrWLcFvbqkwR3fM9AS3yo0BjBBSv+cWo0mr
         YaXWg3WSMAzYI0jd5qapWNSZoqErzCsKav+it1rldPp4heO8ug+8j0fsA39N4ly7DK48
         k9pw==
X-Forwarded-Encrypted: i=1; AL+hErGmYaCR0quRtpWe3tvens0EM0VNODvLvavtLQZwMpXhIuF26wa6mxUJ5M80IHG2/MXkOS3PtMPwdw==@kvack.org
X-Gm-Message-State: APuU4Z/sQvlCV4pzcPlq0tN2GMIkI81gnfTPd4Zdh/RiJuYbGdXNDeEy
	UWtorqEt9cHjdG19eCT6M3Kp7au1O9Mj61EzVC4ngA6l8QPt3Rr41cubtcyZ2dnV3h8=
X-Gm-Gg: AZFdTZcZtu8WYaPTAC8C+jCU0xLU6LvBkTnlOM8KN249poFhx1FoEPGEuaVAqENekjf
	0n4ewMrTaZHhrohnh+wUHdRwOlLqhddSU1972DUFWVIfqcRFF7OzjAXlhyxi2z5rN1lDOKlsQCC
	WReN3cyiMfp2X+1tlLIaQo+Y/COiFpFaiHBBrmNeP4X2iIuhsGVIxMX0GfsbPNsWZKxlqtsUzQc
	O5znX+xbQiJzmFxfNQ+LHQhm4a/nnVRY4wq4UzkUfWV8Nbwx4UDWW4T5xQMe3cH68ALENsQOFTe
	MeXbWls0fiYfms+KykbFykiHnCELdeqaFAClgIJGLnu7io2pCVIokrZSpf6A6Ar9AoDdWmrleXi
	xWBL0bsBoWyIKV3arBZCxAtlzvODjzZR3YQqVFpgZFh7xpMGZrNjk9XdU+XdJ7cc3zFbtB9Bl0q
	/t7kikw3syfd2akDz/xoMk8UpPReYstTgErPdqefDl7LucbXagk0Rw2ANEgJnEnC/y0UtA/LeAk
	azgvsNPPadutgCQ2FuSd/4Bb2y01dZIOaMw2nJXzwJh88Qd2pCVdPLzAWky6dmYTsgWPTOfOEfU
	qIOxYkl+yDfUmjIr8DccoGPGrN0OSafN7V05lrKBzLwgH1xiNRfUXduaN9upoNs4B0yvUNoOsVz
	EbyQnoTzF6dqtLuIY669J1X+R0htvSUf11syasuxoKfcvUSg=
X-Received: by 2002:a17:90b:39a7:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b41c96302emr57274483a91.5.1796085628201;
        Mon, 30 Nov 2026 16:40:28 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net ([208.184.142.138])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm25587432a91.2.2026.11.30.16.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:40:27 -0800 (PST)
Date: Mon, 30 Nov 2026 16:40:25 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com,
	akpm@linux-foundation.org, david@kernel.org,
	enderaoelyther@gmail.com, joshua.hahnjy@gmail.com,
	kmehltretter@gmail.com, liam@infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com,
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev,
	zhoujinmeng@bytedance.com, ye.liu@linux.dev,
	linux-debuggers@vger.kernel.org
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
Message-ID: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev>
 <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org>
 <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: CF1134000B
X-Stat-Signature: oatt1kw4tauj3du7jogh4zggzcmn1wrq
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796085629-247142
X-HE-Meta: U2FsdGVkX19x8ZbL9usbjpbR28v+txR52+Bcd8WhCipBFQ5sR2ybthDN3sBOEOQva3pZAC3u0fn3cn5NWx+sOglxX0/njO76MAWG9GKhz3yUKQb0Ln5T3/Tu30OsUXhIILHZX8ajS+fvSOqHkjzk9eOqsgFubaIMNo9gVjDZmLkVJUEwujscLA3/0MVrfLJROGZsJQJQ16A71GkWl5fJMzEMI1EGvkf3fRzTuIe0b7RMRRbeyX+m8Ub9nE5+FwaAHoN11WsbGyaCCzrN8Gtb+FTqajdJR55sLY9+93YStC0ufARrLeoRULfNa2RTXvF3ZUbLGJvMFISMn2PVn6t5mUWhTbs/Woj+t0hw//BSa87ST/jjgPMOT4dT7XOcuzruMvVZ2U4mVDENe3c9GtzxO15vkP7xpef2mhpJ2XHVXAQBOzVVEDISaAIsf9MWdR3DSIc8eRAYtY73bn+jhA0Mpgo3I9G1JBvj7r/W3ptV0/CeGboqDz7jfhOg1/BKGUI+zSFJ/7KQ9d65xu6ChOhCCL6rM37CzLx4w06Y1gsOQRc+HB8gcjN0KCVRabEknCYbHeLL4QgMKyjWlJHMrcvzuiolQp1qPXSt7vR+V7MXHgelR0uMk8S4dZHFJ65jV04RuNyCa6sC43pSDHPa0+qj5rseLA3Xv4JI4co3MazOMYK892jqgOGXkcT+F6z1/2SJwu6eZ5ymhQT6qas1D5/FKVUNvcaJ5WkVrbmkriG/2rPEuw7TX9VUtbMoH2a1J9KEVLh6e/bSKVZpv0edHMb+vZt+9K+Oiq+5ZoGZBdpT9PSJcM/At1A/TTaWnx17J4X9cXRawA6c6aUgHiLrRszi0OvsEgZVmCP0A6E/iEqj8i3RzHQIFAgLA9mknfm7hAdubsza9vHpd8g1knm9dL0ifXS/dAItYar5Bvpz7qATzi2DLUsh85l4PwF+BUGsQrFGpx2qTtWs0Ny5fbKIwcE
 0DBpsgbY
 FPd7SBWQW2UGi0pV/lnahr7EA31kDj6NXhTbqo+OoOHI3O/DAfbmh5uv8mHHxmiAEfJTO+Vj+T1PPtCBV20RRCQLm1s/7LImWyzg9Pb8sKz/i0F67+bdtV2a4LjVGYQLhw1cx8iIia5fCHB1kzXeN/Gb+TCzQQ5bU02/qBf5b/b8VQx81JF/YP+jHotAeu8zwFVxYpCWIntn4RIQ5Vz75EBYc73ex/aaRx3W9vtVhdibtlq6WPcT3l54w7JVPpoqv1bLL6/FPK6oE/eqzmjfuN6mwGzQauUCeq+E16LA+3+Qdc12l6y34NS9KNGquW5oQb3Sbzt1rWsvRDTzbuZQJ060Er2zjGC3RSWRuKBtgXR7c3WBBbnRaeUgNsFCgiWcKLip4wz3iVrrd3PkTxa79cRcnmNVYMwxPoT5/czS+g6Qiiy4LbhbkxSGHsMumTEfm7HpqVcUsH9QryVJenqykaGLriwddJpDXPkoOEkrgs/ZJVHBD2KLSaraGfszVOQhEHl7nKKuGFzEfFoYzMaNADoij5RQ6UAgYG5x6eyOQXrwAvOTm1NxG/16ijBWPCosj9vXu0Ygq+dwBYujY+3XlLx5+kCkm4qhRqhRgUchHUzhlB3E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> Hi Vlastimil,
> 
> > and automatically detecting which scheme applies (not from version, but from
> > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > tool does.
> 
> LGTM! I'll work on that :)
> 
> > IMHO it's better if the support is part of drgn itself and can be adjusted
> > with kernel changes while still supporting older kernels at the same time,
> > [...]
> > the user, who doesn't need to fish for the right kernel version's scripts.
> > Which may anyway become out of sync because nobody notices, and are only
> > fixed in a later version.
> 
> Regarding placement, this ties into the discussion you, Omar, and Ye had
> back in July:
> 
> https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> 
> For tools closely tied to subsystem internals and accounting logic, I
> think there is still value in keeping them in-tree alongside the kernel
> implementation, as it can make tracking relevant changes and maintaining
> the tools easier.

To be fair, just about everything in drgn is closely tied to subsystem
internals, so I don't think that has much weight on where a script
should go, and that wasn't my point in
https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

To phrase my preferred guidelines from that message differently:

1. How reusable is it?
   a. Very generic -> drgn helper
   b. Specific but generally useful -> drgn tool or contrib directory
   c. Very specific to a handful of developers of a specific subsystem
      -> kernel tree
2. Who will test and maintain it for kernel changes?
   a. Kernel developer -> kernel tree
   b. Author will support all kernel versions and write unit tests ->
      drgn can take it and maintain it from there
   c. Nobody -> either drgn contrib directory or kernel tree, doesn't
      really matter. The former is usually easier

Thanks,
Omar

