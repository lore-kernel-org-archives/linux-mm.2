Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C6C1606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0ZoWE1i
Received: by kanga.kvack.org (Postfix)
	id 32FE86B00EF; Sun,  6 Dec 2026 10:28:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E0966B05B1; Sun,  6 Dec 2026 10:28:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CFAE6B05B2; Sun,  6 Dec 2026 10:28:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB81E6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:28:35 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 73DF780769
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:28:35 +0000 (UTC)
X-FDA: 85513940190.17.BABC8C1
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id 92E881C0004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y0ZoWE1i;
	spf=pass (imf21.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796570913;
	b=TWo97EoHV0+FVk1A/B9QcVohvbP74y/F1rUfp5fk+0+2cjGHfT9MkENvLLrtvyzFwS/MmY
	GYtOhZkj+xsM8eIo0asiXldB/2aUXMhFkAqjDssJYuOXhbrIez/PuC9f7hPuv18myb/P5X
	UBbbpbJ2knka1/eP26LFlhqOrAw/rQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796570913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=47K9evvfFRhVJ8CiZE6Cl0BYg8wDDwFr+xeNUctdxpo=;
	b=NESFD73kDy+ti8bxJxmSuh6B1Uz0qM4c2xrLxNAEIqgmJBOTAV2gnNebb1hbdeB7A13DQs
	1/MRVfJGSeSPSqwSNSwjxly3r+Qgxa49HJPTDPe6FiOxLsLEJ+GJZafdPqT6xw+qGPSzgk
	W9Q9z5+tOSdpWrsAaPZaqz63clrIMv0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y0ZoWE1i;
	spf=pass (imf21.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c54840de9ddso164130266b.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570912; x=1797175712; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=47K9evvfFRhVJ8CiZE6Cl0BYg8wDDwFr+xeNUctdxpo=;
        b=Y0ZoWE1iubMEinMebV5pvErsweQTF/VHZ0AI83rAIV+qTLLN9BAgF05RICgMz4gB9o
         aq/cch18okMCnjcpLLd9rdQEEWuDQLerChk3q2VQSOIhrTpc9uNcIqG0Z281W0Ioutoz
         KVx5UP1f+4gkR0iUyRybRmYzouijS1MrXpxt4A2Z23S0rMlLj7Q5yNSnOEKj1Gah8QpY
         R5y14ziTcIj/sZVWwGjWAvRNawfVrFhcpX+5ipeDi3r4R7aai5ri9WIxTRjvTuxZzVxz
         Yh6VxMuLxQm3gUs+7IjCjPB95wLe9pR0aQa4ca/QLjV5HlSkwF1R6hPgDUN+xXMSyVjO
         IAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570912; x=1797175712;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47K9evvfFRhVJ8CiZE6Cl0BYg8wDDwFr+xeNUctdxpo=;
        b=gL/KS9ZQZGBafTuWkMao6P4qcapCkLt3M/sgjyE9nFLwzrYKRoHxO2movPkMKPoY8s
         abiiL0zoKB7hAMsCNTqOXkIaiBuqQ4Lslp376Partfs5jCmG6vkei0+vB2uRlvA/H8Xa
         dQ08f5dDAPw4rQ/yeY/EzlDWttnEliEhn3MOMC6RJyfmxFGx4RxKbc6wLaZgUqCkmsof
         EeYod2Gn7qps3FaPV6XUxBH79Sl8WgJHqEDlw9REVfKfw84y0a7bWSGNV5FtCMUfsyl0
         8kngsGXts50XtADc3aQ3ZT6W5KpD6/FLzeErR7wagLDTPScO9X5uRDDFyBnCSyEPSIa1
         i3xQ==
X-Forwarded-Encrypted: i=1; AL+hErE2QBLRxQ+zeCjCRrcjfIGEXD3IyjOULJJzxDqM3ZH3SfVNRIjq+//1ZeQW7RU3G7UzUFtdboMLQQ==@kvack.org
X-Gm-Message-State: APuU4Z9a1EDa1KJJlCKYKHbevbV5TIOo1cNDhH9cre+B6cM1eNE7/QmX
	kX7kbK09DrRi4j4pxLoCK0AU8TBwiS4sBwjUWLFQ5fx9py8mMEhxSIel
X-Gm-Gg: AZFdTZcmQ+jBJiyAc5ZFpYjL7BwpAs5acTUv+2nh2xeNd5HOKAB+SJxlBFX9A6y01+j
	lnSk+B2flBip3iIs1xpxUNRoQGA2srWfyhnHw27c0haHTzLgpGC3zy8yNlIgFPC5fECAVDwoVT+
	TQ692tjClFBDnRxjgec6jnZeABSxNbfkLrPzRcqwBn7GYkmQEKbM2quy9H9n34go7FPl9voGtXu
	7aKJTlmcHllRSgauBHyJTqbEhSU0wIt4U+6JSPPiM3MDtXr4QE/8BDWO2zZMeV6mpJIyAMj7J2L
	IjFUH5bQekOZ85mS8hyPx3xj8XR9bdF7nMiprLg6VVNzjOyOp8YNrFiB6LHcrK+R+rv09hwJT5B
	A8xMYcycSQ/N96hi2O9eKWMDD1iwG38QEJSr+PL9zfQ5QsAUchdjIw5dekKAcqLdsiRB0et7rtZ
	c1X4I30FVOy4E7Bw6uR2iYcNtnp2y5es/TKGnCsNImqmbwygxrovmmRGykhidaZL03X36IS8b/Q
	+uwafgD46Z/v2Kct3B58l9+5K68AtBVSI68Q9YuuS1UE8B1NMUibpE55lGCxB+UXlwEwA==
X-Received: by 2002:a17:907:1c94:b0:c52:6893:127f with SMTP id a640c23a62f3a-c5268931bd7mr456636966b.24.1796570911935;
        Sun, 06 Dec 2026 07:28:31 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b433f23sm343061466b.69.2026.12.06.07.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:28:31 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 16:28:29 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Ye Liu <ye.liu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 1/8] mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
Message-ID: <axV_HbFrBr_7fZ6c@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-1-6ebde19040f4@linux.dev>
 <3906ecb0-f548-4695-b024-23a235ee3ce9@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3906ecb0-f548-4695-b024-23a235ee3ce9@arm.com>
X-Stat-Signature: cfcwsynq5f3pbhsn7o4gz3ijdtk567i8
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 92E881C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796570913-481784
X-HE-Meta: U2FsdGVkX18WfWlgzuCl9Va81I7VB0kikNwoLe+idYMmNhtUJfl/zejeL6cI0ew7aQzu4M1ikFefgfNWOobQa38dF8d3GnOvRqxisnU1usWqrH0b3JC3BEhffFs6x9amHZYBbjHvW7J+uTk4XpUF+9fum1n8HlcaTh0e5+Tw6lqOhrp+ud4yWHtTPM5CdnpG2Eh2qLM30j6J0cU3XOjAznpTf6XXq+BpWHzos54AeW8V7GFlebmvkoR7SFex0rcOaqN4shJ3EvK+VcvIrGtnb7oBsJacp8KbQNRAOiV5LVyi3fISEvONS489xHqI6GJnU0UjTyM/LLfjrJ03auJvwLzOPR5wMmcQc5PP/eltJke4Ql4oUwmH4coW9Or6Vkza8xE2UN5L1L/cBdWTpBw5NOPr9fHZ2cWmrgRFlpr5vbikUImGsvo3dvIv1d3iTqkTHa/J+cUiGf/QDEilVYPRmvl8WrHyUWqHFqVU9JgyO2WPI+Oiw/+ID3HtUHivq7zh2A7HjrTSzzZ2oFgGTL3WT1zMNWae6wWKAxnHqUWNiPkscL8LCrxWESostbcwxGvsXyvC2extAspEpVkuG/27j3dih+OWOoBhqIcUWokdnuGvvVDvxOkb78MA3t3lWfvbNbZJuJjLr1nXXhFoRdwxnrpOlqBY/GZoSUXIpSL6Tml2RJfkgNJoQx8OriCLKySqq3KQKZ+etC+YfXEtm7vfMVpq0RpMxF19Ru84tcqaqhmCpHzw6MlWXRsZj5rsfkPc5XpRC4X7Jl4svP5nG+NpmgScRyLLweXZMUZr7/VN50hkqU6CurIoL22g3Wv2hZOYbh16LFKycpSAsa6li1InykYgm2bQBiq3gQgsxExDQcU+anmCT/vOxkN1i270fAM/g7gd0OJPz3XNcnlNiLVKwxJ3dqFvjouPKmv6JUVrXCdexevI092QeIeaOTGpSCLoXsDYcTRTERHSIJVVhRG
 uxqfwpzJ
 2/VZzgom0JTVLIeTbPJfX28jgLtx0AE52p9h5deds7CtZrRJujcNqPKiVM3+KFaVcH2oPWY4tlTrG6eVAs+8yLLzPa1Ic/BbvycA8m7aCFdjIt0OvbI/cemmF5zK4fE4ll369EOm1kP8sUCul/ClAsOym3tRO9IEjUt743W2JpmezghLUfeJ57JwB9dUH3GrCUHJjLEButHHinsZ38GMAdBZGLKu9X5JKbL24fMPxLJAXk1GbXDBity5LZACL3RFOpjAF7C5tBO0OzplYcGqgYmuFMNcph51Q3dahuZxXcnVsl8givN3go2+R/0a4qL1eK2M/o2GMmbXRTRv+aR8Ea1/xoQLU9pyt0BXdk8c3YVsiXhyMZ55ouNbpMWJbMChs/B5+yxWcj8O9Cv3PYWj5bo3uguc1w9pRiviQEDCeEcNCXtVDQHV3B/eN088G2mAu4jlQG6ysOnV4fFmhzE+pZL6uC3WHtgxgtZIN2DfkpyO8lpHC6Xs+uq7Xy+WUn+yPjnXVFnK/kauloPuTUjrdkzH6dkA/M0cyDsRTaWqzw1hKLmyCjqkTlnommM0ohT5Wgf2aEc03Horg34D1aHm7LLl3IVqvHPkMARPmSgs9yX5fNY9f+GmqEXXQmVWfuGdbWp7TFqV2ahTwwfJGlu6GYYCLDO4g4N3WPqLnW586Oy07gDbjSbYcKyyoB5SO5X8KRW97GyWlnjUiGtFh0zO9lD/ALNVNGpum05pWQHQEBj5K9WBBxNRyKYxozkLZReLrr0MHtmf4qAA5eqqohNn/6Yos1UbMTf0ARMTmGF4+jw+VkcHDWoL5hh6cGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:59:06AM +0530, Dev Jain wrote:
> 
> 
> On 03/12/26 6:52 am, Ye Liu wrote:
> > From: Ye Liu <liuye@kylinos.cn>
> > 
> > Replace open-coded & ~(align - 1) with the standard ALIGN_DOWN()
> > macro, matching the existing ALIGN() usage on the adjacent
> > vmalloc_start line. No functional change.
> > 
> > Signed-off-by: Ye Liu <liuye@kylinos.cn>
> > ---
> 
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> 
> Might as well do for addr_to_vb_idx()? Also could you confirm whether
> VMAP_BLOCK_SIZE is always a power of 2?
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

