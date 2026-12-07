Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F84A606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BhP4zxd+
Received: by kanga.kvack.org (Postfix)
	id EF15E6B05B9; Sun,  6 Dec 2026 22:01:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA2C86B05BA; Sun,  6 Dec 2026 22:01:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D90F86B05BB; Sun,  6 Dec 2026 22:01:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A6F646B05B9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:01:35 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DBADA40902
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:01:34 +0000 (UTC)
X-FDA: 85515686508.01.E2A32A2
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0509D1C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=BhP4zxd+;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612493;
	b=QZLgrjz8WnrVmhWUOeE9xDOml5AZB42oHijo7ONwF6WsB64+qSx+b0BAJNgvToTjDdy6bt
	eDWntCGijR7u/WJbR0sYhnhWe7mAY4ftxe4Rwe/gdx+Pp4p7ZKIMnZG4R0ThxwV+fQeF1/
	6huUzKbejyIF+ecyxYnO0QF5gqeIXzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=q7nSBIU1Vo2Ej1UgGCsM4S11YeX0jASzgOu+6DmAkKHa385pJc7HEkeZ3zKEbg6+Ov+4Vy
	MrijbMG5YN5ULluidch/Vpak/siM9Dkuz6iphb6ZcRgzN5QBT8BGExtC9NhQg5XwIDi1qn
	vqgqFrqHZZanZziCMEACSM6aVbJl7v4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=BhP4zxd+;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso4350286eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=BhP4zxd+gXO371QnFrmOq0nZN8IqLpIvCrLtqOzycN+6jJfBw3hBp+N5f1wz7IYGzT
         gJiD0EmjgLk00zYciwFOCzDZf9hxqB2vpfF9wcaZlDes9hx0NeJtadwjxH6u8Lapp78g
         HxN35/x7SdJMg9QPJ3tASPVDpGOv47Mm7cUno=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=X/D3G4R334MEKbviIjesUlsiiPUTrCIXDxzh+kY5xmF8Ocx21qBL/UYX/lsAmoy9Dv
         tEUaZY/yZTd2bsdns4ZHQg6blZAx99yPzq5OnVXEh9AalTpY9j5gn8bSWn57aCCr37Dj
         3c2EQUcH/LPYn7XhR/NBf9H3TKjIIK2ygFXFwmK3hk0mqAwumu5quy29+XHHcrGGsGEc
         nE0FhiTXk1stPlVTcy7LGsMvQcjW3IWs4fgaiAy72wbyeajL+Nwlhc5nLWU1Ueyk+FIY
         V+VmVlD43yuA+mZjrbykrAqXvEYRjcI83d8Oa7zbWCCmO3Wrd+FgGqhR4b/m4KJ4Y5e9
         X8Lg==
X-Forwarded-Encrypted: i=1; AL+hErE9bY0DFQzcObYMmNUGSzXyoqsfAX6+2Jh0ZLI5g0s7eCTRJMJqhHghpeiN9BCjy8iTKh+jFibddg==@kvack.org
X-Gm-Message-State: AB4q+uH9qd00I4nDXMM4CWiiIth44pwp6ca/wuCsX1o5biIe2KDPvJgY
	MkjquRKz6XQVITuH+QgYIHoCnVIi17W0HHYAE/H7XJpWkH1PwdlMfHR8FKQV8ZzHXw==
X-Gm-Gg: AZFdTZeKx3i8m3kGnqB+gtApRejWxXYzHBkcrC7atA6KKbMdrzp18DV8OMblJSvER0Y
	y5jYHItQqeBrGVnMlwPnQwGGI6x9tm6DQhtNn4o7vxTPxnmsrLNQG5UDV1hcsJeWaRM1XJZYyez
	1YXVfTg43Xz0zYxcJfmdX3L6MFNjFMr85hjHrJB8mK77tg08ClRtxeDgLxN5MnuUeCt2hf/3Zyi
	KpA6AWAu3TacPVL/2d8wS3OW0OxOvcnbZwJT6O7Oi2gEgP40Q+tOLeZIQ9RX0PNc+C443+x5fR1
	NELhkyOS9rdtqhTzW0BACi+CY9xTEO3CigJFVlKthd1fA0tPAjHC4GcZSzIv1ZJsp1QMxFWmtrB
	ypZcooStukgLRr8S5N9gpPzYHeZr3HU+2/3sjrznhLNT1FqcOeuOfqL5Sy6cJAPFPOIl4qUU6tT
	AnHEh6fC1XSTbIQUCZsD/MyaYhNXeD6r52w6UR5rQveiglbhWexVSdf74VB5A3xGuGD0Yh+mGY1
	pYnJWCWxscn7R3R6FUHWUYVKM6GILKUPyqKLwgZpDcqCAXHIPdJ86Ut4WkV48pXIWadeRhLNN2t
	aYrUvQjHEUVq9OzPFhM4R5OeZOINrZgRtAoo9PVaoJEs7IxfSDayTrI0lWSIYaLCbVP4WA0/Ixh
	WQ77MhtqUMyDlpQ==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>
X-Rspamd-Queue-Id: 0509D1C0004
X-Stat-Signature: kzmhr7pj7cmjbfj9magoaf5m4y7fog5h
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796612492-169835
X-HE-Meta: U2FsdGVkX18PIqBevAK3LlUkFOsJzd9lMx8iWBQqCCE06FiINIhsV9xnvd8ar4CxTPyrctNZEZRH5bX9Q1tQ7nn6m0ZUjTRxfDfTPLJwbH53UhlAibXX3UMsKqyX9flvcFsiIPGyVgGPrmllpNA1FEedwijH469m/z2mIe15c/AvZFAkhrMnip3asledjdyyKlc/bxLk8AfrCN9cjBotQvVsNW9Ns1LSP8OpaGlg6N6zLmwweYA4DsI4mT2/gbRer/vVDYaQUrg6Vl9YH6sDU6suVXbvOqGOUACqA/i24vS7s37bSw0jvgxXot0R9IBYVv6FhP+9kwYQ7TvEgOAond8miCqiEM4QjlAiW8gvuCMz3oFM5GQjmmj/m9MMHItpQFhY9kYfb+jweih7yQDFpFOXjxyZoqqyqgbQXIFklc66IGHxFE1+tgr7QV3JjIFbWMvljKdhezSbjPJn1akzb5TJe5EqFvz9OeyLPQ59jYsPtHA9PX5CS68+kDjgm9dwLMxWPBUA80W0OrXw+p2hgk/eeCJ45OixPons0czAPh5zRZBXcn7Qwm/CcEr7HVN+AxS6y3185ULzNSa3xE/QELy1sk0GtryDjJyWHO9FSuxr64yRj7jX+Xz1yZf96eMbirMQX6VmWqW1qOItaEpl2/3I+Y0Jx5rnJBGbH8YMzTHBCs35DfQbRAf9YtgntORJYK4Ucd68TKR0/zfYGeEFL4zFz8N7aH6uzVpprIQI/5W9yFpI/90G7dPqfgwbt0He0ddczY7ljs3C6virQgovTXXNsVpheHTNfbodDOXbmLCrPMrdBQ006IPqlPSkASi2Kxyg3lxr7jZWSjgfxYvXk+UygJd2xbONKU68YoctSVbRk7tdlkWx2Z7PvGAlQxm0uIavuzFCzRR7rkBxI0SbogbNHmDY8v9jIfHEywmIljUcL97K2Ad0vCSjQRHjSQzn6dvY6oepo+xFxTio8kB
 ol3U0etx
 dglZnwHX2JpxhbTfYEkrPOhiDHmeqX5+hMSvXOxoveBFbEN9JVhivf8P7G6hcRA0kOFoZnH2T3NPvUZ3tFF1871gh8jq+tMZSkbCUAduflSWu4Rpq6iZoXE5V7nTXVRNsArpcynwr7IKgJTVZ6gyWzorjk++EY/bnuisnKFpQBVPh36uGMJ1Q5/8PigHC8eUIyhVbz3nhf1zHmrlLZiUQhQtGt3biun3ReoJmG/VH6Oo82H7ryzH0DTelxJWcDkDmoiUdlJeyTylYHP288oRrIcFpF2yRGldq8wof1Mi6Ezpay/MRuBrqs/ugaMME6W+kz7ANKnvyCmgwaogBQ2i7gYr1p2584LiK+JPAPDJCe5/LSPr9Na9/8SO37mybhGohdj4tTTCVXwzzlPa65uBppu71tAZ+iuDF8UDN36vIBHARup5D4o7chRvlmyXYR+23mMdo9R9UzuvBur9Z+51CRgkaHVdVw1X17mcj3Bc3/M1fDaDCH6cUykiDaqqZkLd6VoPr9nu77Hva1gTNN4vZlPAa8j5EJuUlM+Li2gn5yKkXSI5MjnE8GLJHT0Gm6ukc3aJ7hfkFOXS2kWWDvjJAkfLly32Cw4tHZ7ktqV5UBdnO13KlxcciJ7wK9P0Z+W67lOGZY1Z5ffpOD1Ck1Q35K4RY3CNPRiYNeTXA+jyww7NSZnU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).

