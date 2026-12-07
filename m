Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABC8E606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hSf0oYvh
Received: by kanga.kvack.org (Postfix)
	id 5BFD36B05B1; Sun,  6 Dec 2026 20:14:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56F036B05B2; Sun,  6 Dec 2026 20:14:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45E8A6B05B3; Sun,  6 Dec 2026 20:14:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 199716B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:14:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 91CD1A0886
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:14:29 +0000 (UTC)
X-FDA: 85515416658.28.68878CA
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf19.hostedemail.com (Postfix) with ESMTP id B661A1A0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=hSf0oYvh;
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796606067;
	b=bw/Sewm12+pBFAktisCA58GthQevTLmobfD++GRcdy2FC/DBL4l9mQ48xNI6/qgm/WkT/+
	oKgQYK9ZYWV1OhZE3oF9AdpCSi41KW8jqOPuYfLmMBoCUcjKx8Dinq/gzGJP5KDOeR12dU
	I6BxwPfZuUfKLAjVWSNAB9NTA8VjrmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796606067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=ir4EVeFigJae8IBgRenzlvsPGYrglMhSqqWcT5uzrn4UbV+qQYMC+RYG11RNEuLpgM1Tqu
	PbYl7J1iCKO9WydkD1utSwg8v41YjgaHxecu9Aag9rKY306Nbt7HGAGsx7BH5h6PZfuBte
	OCHQ3AEmKLmdo7hG+TWqIYpJN2SYUnU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=hSf0oYvh;
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so3910768eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=hSf0oYvhE25HQGaDduj1+55FaEJbOO7elAE1EfiMCvenwKxrV64BiH/QNr7ggDAh9l
         Jr5rGp6jzIV94BgqFBPB6iywZdXwdTA8NueenORoZzm7YzRwXAFk8NS1Y+FnU2b8DBnx
         kTNp4dKV8l/4TN+hpROuMTviGxr4OgwZYOtP8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=oC4ATzSeGxoBnxDJTMtMawNanNZaSIZKANXIjIqxnvsS5kSzcuzbY/a9XZcmN/X8G3
         hhTbXVesvKyZybbHnp6qyZCmaf99Jt1aRBz7Djrikrp8noWXi3t5EOLP7zRnJowZSppi
         tVJ5O8DCnqhFGES7GA+ROFNdAaZNJ9RSoCvTSYJnztjhfbkO1uwSrQC3yxLvctpZqJ5B
         FLSr2HzE59XdfKOVO8ACEITGToRF6fnQT+hmBiPclE5Qow6OdRtwiIoJpHcDoja+pXoW
         ll1FbeUgSluYYx6DCT6y47+GhyBTOv175whbfoP0lZ5Jjw2Hb31hqstNZ0cFXYFtqmaj
         F9uA==
X-Forwarded-Encrypted: i=1; AL+hErFHWi4stKhHB3s3jqmvxx15wMMIgz54yZBcWN2CS8USCli9V2IIc/9gx/a53sWQl5qJZPihiNm8Aw==@kvack.org
X-Gm-Message-State: AB4q+uGLl7tiYtjolzqYig24vxP8N/yauKscLfhswwfNqoyqxoaw1XHN
	wR+Fw0yva5xz+bXOu8zDzyeuxlvEqzV3cOV88G46c/5T+jlXIoYwbsy/OyCY4A+xow==
X-Gm-Gg: AZFdTZd8aO1WBeZzp+hHbmw6LoIMKvr0ZyacU4ODS30WIuH5MsgZeS6k0qk/h3toUxT
	XjoGgfpU0lPEBRNjs7Eh4zL4SI46+3GYpNo/Mr2R/htVLFl0h9/VMrFONtlkUaMjju2gf2ppnzn
	esOOEy/Yb+LQOyViiI8m/JSTAlvDAXw0gORh49sq4GgjGeF6I+iSHS3DdDgL1DWqLoyliaBWc3B
	ahXGFpVx3HUgTyObm58ACpg0yg+bOX6arnB9YNLHQ3xpsX95FHnJns1e277Mtu7HZiUacMova66
	jPm/t8zdgWLwSrwjeSP2kRFmnMapS6eV3n61s4m9HqYYfNrBTrx+2vbdAAR48l3vOr9oQKls/nb
	3vA6HTtldOcleiAgRdPgcgb0TrrmYXlLPRMjEI0bktwxBCuC2ydyR9pwfx9DASi83EupET+3LF8
	fMuGc7GoJVA4qinKXn2vDlNqEbf8L9OOmN1RWh1Y4BvIyE0yxFiqH8kobA7ssNhZSzgdA8cAPn6
	H8SGO/hY5ul7nwFjn6R4JP/AGIJihvpO5U3sXHLAoRyD4qkK6JBIIhtj+QudFfNV9XlRAaW5pyy
	D+lachbQiGjohoPGefPnHNxrAHGC9HH1T148GICWt4cWOjPlLgcnyZSeAy4NdgSiMIP9kfl7T5m
	3R4d3FUfmZ94jGA==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B661A1A0014
X-Rspam-User:
X-Stat-Signature: 96cwuaofqjsbgakrdgzwdf1gizuj98ii
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796606067-613030
X-HE-Meta: U2FsdGVkX1819j+F/4vTs49FJD+jDGAX6uFzNiOQztavI+kNRiDwpdFg/0NkptLfCo2ugKEE7XFGWthRC7qg6cccm6tkauN1daIQ2mZKeWlhBdi4Y6CBTNzvFq1EnI2upGN6fmXryRRmhHGVw3QjmARMUapstcOkxx33OWWtLtNWhXFvMVUyVnJ25sFtH9cqmE4YqImol+k7o6E375pQ4E89lAraZJipu8h/dNwnD4Fe3SnJq0nRR8qIRx3vsgtz2+K4GJ7yTwmw1UrdjtS30HXv0LoXeYfkCC5ZPMwKX2cIghcjg44ZLIQpFxOOV7Ng3207txw6F1vMBj6c3LbTJcPMe9ngfqx6+6oB0d3aikZ4xFzsrM1eqIVk7k7oQBBvUuDxETyJHSb5oclcjQqD2Dqid6SCpdBGChmD5KwjEQQFDjl2hyqbM/zxUEl13WBkHy1+lizt2kuWAz/GB5XAuLwtu7BMDiNjdebOKu23yCnINz+MeGIaIo5DTlCIBGPWGWNJW5CBHuMjQn8OQO41i/lOBm8c7Bvo3OzokZ2ndgo0hXcyTSHR+UVMzNwrG0Lw6RQhs3bdeFr2Albp9d1QUjGfZ2IxyHq9gUvw/jGo4opD6O5Cqg7NJzQ1rfDv/mMf6ocCsxHBte1TokGwUWUfoSdCLEv3hLT/SVZq1RVva95XiACPJxAw5hZzEJdPpEA0ygA/wd4Y9ikFw3uxP2uhFqORUaxRntrW9NdRQqBr+JMIDC0mxjceIci0G/HRRKgeDcChdbvG7NFBzV9VR7ZKQ9VvjOE8CX3Q+M3TR/XbEuydMGvnob/eTY1UCqDr4uAnsYUXSw1/pB8096C/3T7UkGDpsqI8Hf/SzrlyNw9qr2599fdDszAkRcbQbaN0Htcz2rkDxxuEcwUgm4z2YAZ5A/HQl63bO3Ha2qc+5iLe/cDVkCNIcDKsmzYTQcM++jw91TtEHEbyZkFmbxNKLDi
 UV3OlEjJ
 RmJBXmOm0MTLXaWXVFZCKxTbNh7CiA+cl9HY8wYxGlzj2sUaqP9H61wyKdxBR6JUg80LLEqbSLsIpAorabFzfY3v4/sjC7CtMEidLcNgldeIVtFOII9FRn/ccWr+GP+28+EjwafJiC/BeVcKG4kC5O+hqI4faaV5kp6Desm42/yzdcpaE75xVpVd57VO9OFg0QPdi06p8wWnfo/kpvx4c/H4FDAVmkRqDwyxlJBGXM+YFDz4n+pJExev7fGM8zHrJKiCoLLnxgFLJKmltM/8qDN2aMV8o5XOyLcHi7C7BcsuU6xujn23jUoeTZrSuabg+meS5NEwqRxXDtGE3YwWWG18eIj4iJoucu19nwREitek4522ixVX4giSInejOWVSTCMnBM+YQM0C5JpZTs21+NVnW//8jcTnggBQ39TsaIzB0VqFEe7EEsPE79IwixHmDVU+D+TPtAi3sf74txgeCyA1IzG7/7TKLnEiR83ZZzG5pVX5LVKoqre2XIquyCkuf1CiwCBCWxkD0c0axKjb/AEjNwR3lZLWn3ZM+Iv4ToXqC2ZuGuCc9TFfWYu/Gr+DKvUlgbLCb0g/uK2d7ilko1z35ltcmTX2HJpJ9YCfZizOjroI0G+8woZETN7lxC+NyFkVsTmIx0P6MtHMvuuXz3Lk2oA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?

