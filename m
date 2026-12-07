Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54EC8606A332
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Wh/m23U/
Received: by kanga.kvack.org (Postfix)
	id 5C2DC6B00EF; Sun,  6 Dec 2026 21:58:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54C3C6B05B1; Sun,  6 Dec 2026 21:58:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 413866B05B2; Sun,  6 Dec 2026 21:58:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0F8036B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:58:15 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7C000408F0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:58:14 +0000 (UTC)
X-FDA: 85515678108.30.2A2AE7D
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id 84EAC1A0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Wh/m23U/";
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.54 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612292;
	b=1mDql0VM9Wz2KqZAVkzwlQVTHHT45AQcePQ2MLjnLoUDMoEhGWNSHTBeUqIEgpFvoOQhMG
	1jU9kxfLjl51h718Bi11HeW/aycFX1dcIRfFU+emUpMZW+fl9rP977aJsv2lDnY/fIhQpC
	3DTOEY4bDOOkcl9OZqqgx7nybOAj6uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=cv1JNLwi4uts8/B1jZZlbO7gfYmngOtH4O/x4zL2TN/oQwF2ARHqqM/N6yaxBr+Bf32v5Q
	dJse9HiADpqziHtdCg2oY7Vgf7rB9ybtP+TkP/GQL2zHppYztYgevh7EJ6Ke31SYd7fSvo
	UIXyDqzlx47qz+SCW/FrMFWI7bvxwKY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Wh/m23U/";
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.54 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so6536565c88.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=Wh/m23U/d+wQLLuwkfhotGvtnKi0Iw0fPU7llMkh6yXDAFqrOJW+2FMVaDZ+v4QZbm
         p7avgWTyPT3ags9Jyyq95Tfq6X9qDU7xj2vsClGdSo1Fmweak5rCZVEfTrdT24QNfnHj
         qpy/Y+X6qaf+VNdHfRd1Sj0s0FC8m8goreUpE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=XZCAMYv/Bav2xb1Y1fz/xFNUXtC31ZEmHwyzdphuIYlLPcFWYUVJT304qq5vr9Oo/t
         iPc+sS39TpgVMLE6rmy/yQ7qGB0zywI5AWlhvj6Xg8rqdWE/tX3pJaf9lbutSL+2cAaP
         HmUeArp83AhUBgknslQ/iDnPnfuPHL6A/pIF7Cv9CBQ0IH6iZZiRcU/P6U7k187JNlLn
         nZryMWXiJfRrGtZWvhHazXqpgwo9BWucI2oYJbAURim9tyMVbrkRo4laWDS/id0j++/P
         2oePqzVja+KwCQxm04AqxEs1K7aTaxjO1oIjV613Dc3SctXZEBmgo36IPNiKVct0xeCR
         KVrA==
X-Forwarded-Encrypted: i=1; AL+hErErh466YeS8s/dhCEyEkOJkF3Cvnn/Zy5yrf1GA0jmY3tZdgsWVq9YRzAf35oZaC17uZ4vXLzr9Hg==@kvack.org
X-Gm-Message-State: APuU4Z+ZKeM9DQNcirnjbgZlksV/oHo3/byMZmMyTxr3oTWw8u3/0qBj
	Li1oVCKvG2+eOM1YiHkhXM5y9tHeAgq/1KMlOwyfl+kf+ymExeNcZBPsLm38CYjabQ==
X-Gm-Gg: AZFdTZeuxGuTNlxoDdwtMfRB7DsbEWJKkJZQm76alMSio3Ezk609e2UoH2K3C0w4PEk
	sAb4npVt+60A3uUdak28rmPKqSzQqkOhxg3DpFDIQ+WAVcFyNAQyT+v8Vy+RW7Y4I+DjwvSZoKS
	ddu3HjR/wyFnL+iwxzXpHIYKo/Nyc6PeepHFEAOXzMJ1DqaFzoaFOP9fq0CBDqCbw1phqpW+uOF
	zrasAQYtxrR34zON6uf4XkIlvF7YMwrcsQ+YfL9kHrC1qS+idouGeLcp1RpldtnEQW0ebXvN6Tq
	G76u00rk/fSbvQJDkRtkE0QbjswV00iQt4k7XXyyDLwD3s+iKjH/A0VEcvL4nldL+6yYlJ19s4S
	wHakzbY+sE96CWtUGmwL9njt7uYbvvDLZdD97JMvh/bCbWELB8jscDhNadawvg4CL7w7zn0TYPv
	z5CgSdqyBHzaLai+9Z65Wk0hNBu3/kBGiXAxs0j/OTr/tE3OoTxFfjCAuMmREkbs0vXGm43JzVN
	tR05VUyqlpqNtABdNamCKuPlkk9PtFWyx/XQxPlCexOhYy6Mn1jecPQD4z8QgqiIXJCJND6KpeS
	YJwpCsxbARSg+X5NbcwsXB1i0xs8bAHzkUNh+EDLkLnk0S8YYTtfFkIqvK6yGNkuZMva
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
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
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
X-Stat-Signature: 3e8cz4qapxt48wn8bz935patfknu9n6a
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 84EAC1A0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796612292-366311
X-HE-Meta: U2FsdGVkX1/2DB8iUlFRnYztQ9/SUsAjgxCWKc10CoSUQMxoQYl2n3lFq5AMp1E4UUt2FopaBV1b2Y/0zX6nJv245vHjhaj1d0PQrC26gLSyHsE5cX1XEtwBabjkDKl8xpZmjTvfg8eTprffs9epi2J69KMncUdbnvzLjSiu0nWm/psJiFi4/jqva+zOO1t7dzNcP/dcUuS5Chf+Ps4sYyh+3DJVaNoq63MBr7sIhBxRycHcvgfZGVsQuDOlUpvvddSlP4VumlVXYSsVXjT3s0HA7pxVisVim+HCtCEWjGcYrcYA4r5WQlTVpyWhLH6FGkedzcJQbumZaswk1MoTjUpIQ3mlU2z2rdpr0G+LYNZuJMHPZerZNuoRt1jgedIgQpjbXLh7MeAzVstWhvK4OVz/FeU1rF0qpRD6VSD52R+vL+YqVJpCUVdaymQFLsqn6qTw0T20kqDF325SnHIDyXGXLdnnlpHMqcsiuj158XdpIOGXUvGOJdRb8kT+266AryW9OvraVns44SvCjsxATtNrbKCr2dfhvNTL35mL2qMxMzEvfRljxNcWyZjJW/Ebr5aA5shbKwU0BUa4Cddv5l68I50plqedAu9pgm0P93U99sLJU2VK0PruKcQMDNNPbIO8/0LUJNoepknhzoBZm7YAVNiX2sSMDSuvglfNzVLALM6/suTrkb0iB+qCpR2PROe2tas95GH/gsvvstu+UIsIUn0SJvzTQv6sA4F4jB1al59FAldExsQLIAE/k7vfKssptEy6CuFxM9BsMQxgOsknD0PplRi9K5YshW/Eh89sZ0ymkxJl8OQ7EzLfazZndYpeo2uilRYZqpZ7cH5t3GJe3GY3gLdD+GdovmGG/ABXNfWbqjDFs/x2f2zXcs+Az+++RgAWhVqBJTSUCYWGKQzHveG8S9ftMFLmQRcdZT7j4qFyJXZamoVe0BYMjW98RtRGRvkxmxIOTBAcaNk
 em993X/I
 G1faEiJDL7oNDmbjNi4lq4RyrMgzb7VQfV8yQBPO67TehFB2osNgKkV+Nr6kw+Yz+/N2iS51BCFt8qI0jzJxzaw68CrnQgdO2yTnrisJKnHUAgLZE3hdsQCUKRQZoxXjf/VHYWGpw/nL56XHKtpO4gIEovnUV9zfCz0gL4v/fOhxgrIB8hkaJ0CuYOfxwHyC1Axrp5OTuS8k+MLDK/j3LnJnklPDujRxVtC4e9tZC6PUyQiHOYTJATezMW3SQnsNESwWdKxAD0+9JQsES3+HBYjNNN0Z0JymjNzIYB6uSJn3LL68KKQ9rEnVJEN84gioYOyTJe/Db7SOH/N8pyLerODHnF4+iIuS7JaSaWA86Ejx4EVy0g76W651JHwGtp2f3YcIbjAj/TPDqMRocSbGzcZhSbQivTfAk3iADW4L7Fe0iPTwRqZGVGSndYPXM5ZxvOnfCSbTk3TbVmxTjO4vrkhAgAWCE+Qk0gWgUJLoZYPcABnd/d+ZWhoByoTWLYVdiPMrAqck/Nr/P4y/3VNrWdV6LIppduMVjwiiBak0Vu15sFV3tySvx3Gl65J9W8hVYTai32ebEZ14MbhrdIZfVihLWLquunsMB44d4OXvvwvdh6jMa2paKYizKrBXIWyD9BVCYQku+jzDHWCw0CZA1OGPOUZSN1zl0Vjaw9p2J22Hl7js=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?

