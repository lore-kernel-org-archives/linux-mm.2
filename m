Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0ABC606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MuGs8kvp
Received: by kanga.kvack.org (Postfix)
	id D1CA76B05B3; Wed,  2 Dec 2026 21:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF4926B05B4; Wed,  2 Dec 2026 21:41:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0A836B05B5; Wed,  2 Dec 2026 21:41:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E55D6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:41:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 369ADA7DE2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:41:21 +0000 (UTC)
X-FDA: 85501120362.02.D38A35F
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf26.hostedemail.com (Postfix) with ESMTP id 56EEA140004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:41:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=MuGs8kvp;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796265679;
	b=RpdnGHyKZYM8vFRVzgGMhVbMImi6gkF48sY4IRY1QZ5f1EmJY5BmU4tA947T1dfmmeom9C
	vT3bkZCPmyevDMz55XYv2JfJRFlKHvUYYwfTDXm+qeusFhnobBPc1NSWZYlV5zX9CEW5UC
	pivfIoqpCR/vkT0JHyjmWEb5wn3DFFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796265679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=yfglG44qBeTnllQfvs4MzbGXDwr8C/no74y+OYj4282t/OeGk9mBCbL94hagNzvqG4ZrOU
	cLM8+6Jn31OTMUqro5jeVQd2w32o2DDd/E6Rf+4HHzBOssQanL+GHyE0dQaeF7wH30uity
	Peli18nx1b5SLBAQxgUsd/ikVm/ty+E=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=MuGs8kvp;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so18783521eec.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=MuGs8kvpjqVNJ3++YPR+lF35H0OX+1d6hKVv5W/4mZlBC81qAavkuvLkPmuRIAlzvq
         QejxiA+0mfiWHhfw4wtKb7IldtjlAhBhMhXWEQC2ToBdioSsfuQiGRcUHqRTnPeCUrAb
         p9U6Rs/IE0ZOJNWDcfegM/TCV8MXcLvzqPHs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=enZhmqCoUk54hsOGkFY1gJWpAiW+FdRdieEY6prT34vIstpnxdhR2KdelCx8D/uXBH
         Z+/QDsIp5bfJ13Wc8Jicrolv9JyQiKfBf96Sp6oXUJIrGGl9UXUc1auAA6ivG7bRzSCQ
         3BNs6sqOwRlBP87W72cLus6WfczoECP0ABsCRTE3ocvyDEXp9K4W4c7L6qjyNZxihcwW
         ClmYSn+JD/Qg8QWF1hf1F2Lv6jYt7ppHkBBFyudC6m9PAEWWi/Zx0e9Yn5ck1G4zFTTR
         THdl5Ka9bWhnyVEjmtoiqLwCi5ghBAzpYKLOGxP3IJoU9eZFrfzh1VyoQn21BOfdZJwP
         Vt9g==
X-Forwarded-Encrypted: i=1; AL+hErFyj+MWex4PbQTBWEjvGPgdcRaCpApKnbYdROg6TpQaag7+MxFAHEQhvv6mPVEnHQEhXEDrRStdiw==@kvack.org
X-Gm-Message-State: APuU4Z9XJIzOr/Bka9oWqP8qmtMZ+wPhBlFBvJUtmDrWtEj9SHzCgZVE
	ul5IyUXn+BoegVzvYkhObOkw800qvJLytpkkBQA9zQTMlh5rm74vrlshIiCKYQRCfQ==
X-Gm-Gg: AZFdTZc3SK0HEiVLxt/K53R4VEdvf+uI4wFXddGLF/S6BQVx3nDEjOt1fd6A5psJFxF
	AdjbKrGhu3oCsWTCBvmZIWufpApV2zuBr9AxNc98NrISxV/3SRHqJIj/g1CvVNFQstwU4dvs48H
	CyOdtwKALKvLwIIDnodsCWxj4U3gtAX+PU/ZkSU+UYFHb6FuqCGkN0bowB6HVnfc4z2THIfv2d5
	NWAiuWKib5PpojOSf+BjbpOYip/MROP4J2X+YjkaupBozgkgFTkBjceyWWzTrLekq31NgF+B9yx
	WmNNM0/d9qkClHFLRXxfQSOTg9hnvnQc8m1RsGhSgNl2UBizGCW/gRZrTb/seGVgVdcYK2bLbG+
	ibjr3yHE7M6WwAiRCt37IHMKlBeIaocVsoOMHFHCBd/2SoR9wvbmIkKi9lRSvmiJiQ8ge3bLYwH
	ZJEdqPx/DCS1vQnjdOAS4D6lsrnWH4W6HR5Smi2ElZwL1HUw/1gDLHJb08I+mhemjM4oT9SdK2Z
	23W1KpkfQNpMnPfzAhEZa+AjffITXA9knZtnYwL8+nuoCLeihos2v10hu9rV/ONSFBDV2AlVPgM
	jx2MBVgHWSkZorYHjZ2h2cxgYM4oLx2Q61ASDoFs40QAC1+lS5f2wtqdcFVyDQo3N0QKhaoK2ZJ
	oFqr/iecWkc+ASw==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: mmwe5j9u7czsdr1ibfypcoiro4p5ypiw
X-Rspamd-Queue-Id: 56EEA140004
X-HE-Tag: 1796265679-539090
X-HE-Meta: U2FsdGVkX1/bPrGTImjlq4SAGOOv0oXeaLZq/BT/ctcwQO8aNKxJ2PTNOsgTiAJ66GCl44da6p9lcA+v0nzWI3U0b3sCEbDrPH9iAKOpQHuxqUnF7mFeM78IQitResCDRs4UGb1udPTgrc3Y55xMCt8/8BLPBSEDHdv62XJhNIaksZI10mAE5iyGvKkXc1GjLTFjjtGi3vgEu1nrMlRASzIVV9v9Nz+YB2iX7SxWsWw2Wo1GJulL6D6of6fGLwRZpgLQgQUnTzxkQtiyfx1Ug/MToiTz8Gkg6rtvotep5t4hZUTO5NufUQwUxJlIJ2+lQIQdnnjONuPw4S0W3DWu9FOJvuGK2X9NYYBzi1mdV2cRE5caNKiUSoE01UaYpvN0W5P5vxycMwn8EVW7SahV6juSU5IIqwJ9HZXiTcjKq2QcecLVllr527KXs8AuitJSlZJ6Yx4R9174Pckig63VdZ7KbFxJMCJE4Geds/tUqTNZiZEWvGhhDJK5ntcqMsi+UgVOiCt7r8zW7kDaOIhH9HtcvNDvFc6Se+ZBD0INq9sdgEy27Te3B8ghSYknEAGaKqrleerCa40mIyHneKsRayZ+NJp+NQAKN5vrOhDbdsFFOM6y7Gmsc175T7+I7adEA+brdp1aG6gzdF3i/75d0qtJUjv47KpPg4gXQV8N49zi3t/n0NUGF4gJTqYTj7aBtr7cfIyhOi36eItcDOleaIzpasSYF3nMA8P4J480Q2PnNe1B8jRg8dJ0Dx62InKE3KsuLVrDU//KkbY4uOf6PWfwiJO2yt5AY6OPT+pi0JUyUejGr8pYEXVf3+Ny2fWmE9Azjuc09N0BklQ34GR94F/Q+SBt8kOqe0Be2Tbv6bOzrOpn4vnEHWMSUi6RJLvKAz3qcvfNiCDdAWV0r54iauD7zMdqVEzin203LoXXeKLHdK/HSPWIRIn20PgKbIIqyWOliu3eAMcyi7+3dVf
 bLjwCh6f
 QI/ssTt7o3zv+1YGEVIsDx/YmfohhFQJKEpG0/xDEk0Ld90BLS++orX73NpvP1lCyOhiphyYrfTtgd0rxl0Gx8mjoW9sVig/OG27pU8YznPNMDB0Mg+yZc/CTE9/T2WJ6OsG+UDycemZkpLFLW82FglWK3PJAn+D0xPYH5NQca2IiWRt5wNnSjd1AgvhxdKybjz1H4Pzfhy8N1t7rpcKrXnpzGsuwRAoSXmP1I3i0CRTdfYVyZLwwkRWxupdCNlh/n9KZrf62opU8DTCr7IwB43f7ypP/2HOvc7ul0w9o1Z5u1+X9zrobYsFj7cjs1Qisafp6yQ9txRr+jW3cUIZrqDYupIBz+8POg7qn7HBewvLUdROmaS0BeJcRn9yqLNkjJd54h5MQLr8AC866iGv2XQng3q58aDbgwD47cZwow/BQ611D6WksUB68KwI8335Byc8jlX7/M5C8GYxyBvvHxDQX2ox0Leod94zQB2m6cB2W93hae8xohbFYdF9WRPQaoPpaoID2vGK4kZp8FOfVHApg0UQx8ygXjft0Aus7a9+AOnjbBbUwZ5JyUC1N6zdSl9cp7miHGRriSpw7NZ2HdqHuPi0vAMghv/n/X72guSEQjw6pW++3oakcqYkOfTiYp6X/XZh6uMnpkMfHxFLRpAko7iSRUFPBKSKF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>

