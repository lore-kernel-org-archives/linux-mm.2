Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5632C606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YcGm6KAX
Received: by kanga.kvack.org (Postfix)
	id EBCEA6B05C8; Wed,  2 Dec 2026 20:30:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6D286B05CC; Wed,  2 Dec 2026 20:30:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D35BC6B05CD; Wed,  2 Dec 2026 20:30:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A91736B05C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:30:03 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1A9191A00C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:30:03 +0000 (UTC)
X-FDA: 85500940686.08.89F7486
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf22.hostedemail.com (Postfix) with ESMTP id 282E7C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:30:01 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=YcGm6KAX;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261401;
	b=JKy8DyM492CUVNeJo+X1VJ8gLXDaFJOA1U/ZaUFdCum6J96tueiy0BoXRhAC2WTWZ8as4K
	U1Nu6klLi51SaY45mFw9RI4ZP8q6d6NMOwLmazZWCJEF6vkUcUsbortJYt/xHoifXDvV0S
	dYU/+FbgYDCi3kHE859g/g0JjCNkW9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
	b=xnYnfvrf87tFJhbbuo90tsr0zfMA75sgKFixiwhJp+JKaxRh3wUz4J+E7G0MpBZcNaxnKR
	LOUvBVvEoeyEqBfM/SmsgSGq49Hkvon92gBTF8Bu03vUlUIfUTHnnU1pfl05tZnIQsygDb
	p5UY5p4ogs5rzmrwuPYrQZ2VMMhdyZU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=YcGm6KAX;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67921b515a7so14003203d50.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796261400; x=1796866200; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=YcGm6KAXwjeOwz8OmYG6VHiQGlsAcrQlHVUhl80qqJHUSAWQc9rE+kVQFWbRnRFIdt
         gRftg/9/E+BhLQz+PD4FuMWohI2Un96HFvSy7d7CYySwKubLZjbY7LpRQC8Stp2MIArI
         XPjyh/cPMwVkKJ3Z1rXu6IWEH0RL6Ey4SpSm4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261400; x=1796866200;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=c0f4hs8WkffyM4WMYiTas/ziKFFwehseI6mN4aJr6PXQp+SiY7VABz/F6eM/HA22Ut
         p3k8Dz9CDVRGKJ+01/jvasksBD9HijTNlP9uZ1LOu4NkNf027NcjUORqIv6Va3mRjATt
         AziKjamzDQLGJtDvczjt7i6xRu5v2/mfphc6gAG8y5th7geSShRzQZEQcK7XPCCFZZbz
         IPgMkQ0n08xFfPQ9dMwb6tzZvnHw1vAxY4DZF21SjbN/yA+7XXNkIxfuDXvPjhTC7XpY
         3rWo6XXpWU9h/48b700b7OhW//QM4I4iM+vyW1eL9NAfMtLI+n6S6Ar8CKKHeynaREUw
         Answ==
X-Forwarded-Encrypted: i=1; AL+hErG1lelA9BAD/FRltuB5A1Qa9dQ5HMef5sezOlFA5eXQDUBfmYNRC85N5I0d0HzKTx8r8O+TGUlYmg==@kvack.org
X-Gm-Message-State: APuU4Z+YAXGxqFNgE+i2u4TQfYr+LTzchMHEGi2fqhKpEmHtRoYNRLPj
	Kr0XgVNUaYmaA6gzMfXRpv/loL6ucXSCSyMUTIw6JCjGftxlftrxWQ37O5d2hc1lYSM=
X-Gm-Gg: AZFdTZdkFZqlLBxl1NI6EBq2rgnMokffoONf0RDmXBvc5nIjtyMNCsmZKCn85qRgptn
	gws2IKv7jIA7gKmW+rKTeWIboLZsO16hgNF3mZjEVAUm9BAIDg9XQ6kDRwmMUq0u08eohD5F5yo
	fjIdtrZOoBJsOQNYP0byDh5Y9wudAhIXg/z3bXdWUGVzfdoeb9MUkVEpjrmerD+rVEgo+TDocX8
	Tc5twUuCwWEXQbFja+4cOApmtLKJXGb6bp1MDn5vi0tetQ0KEJqRz0Is18KJzS+0xmGgkFcBvtS
	gPyRzTvhQsGbiPYk9jZlkm5XZeYkdzZ5oOUwKfnZrwfXdY4mJHnur7GvEglblIg2Ug4+23OY1xQ
	jHr3ZBeSvmDhKSB4qxH5t81XYE+fHYzvxBwxjIZU4vbV64QDFOOPI6bt3hzaR+tYIMbgBXR0o5S
	2WI2ifjh0/19uSmZGqCBjYkAD2bDiL1ZlgZkcH2UUSy10rBxIK6w0YjL95zSGSJr2socXg5EkPA
	s0zQ3sQ+wVWU41DPpH58j+zR/fMGtkN4bqXBWrvFZRS4XLTIUBTOEZywQp5a50+kstTgTcw7dlV
	guqqVs214lCLXPlGe6Yo1VV7xcZVrApTpGjd4cbF1W/QzLdk/xcpMdNoU6jeO/Ew7sgst5d6Vs3
	JYvQ1vH//ZCafhJfkwArRdx6SpaCvaqVDf6/n+WUxhqjxoba6D54frBay9EtdWuVGKgDErHb7tU
	yGbupSjGiV2yvNCva3HT5oj6PG7tjh2IMMS6u5RMstcNUdEa/Pr5VlJbqVskzACDVcLw0yKgAKK
	jVweC/EYDBt2n8zUVddfYw=
X-Received: by 2002:a05:690e:400a:b0:67e:4934:63dd with SMTP id 956f58d0204a3-67e49347cb2mr14049305d50.15.1796261400091;
        Wed, 02 Dec 2026 17:30:00 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm18960155d50.16.2026.12.02.17.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:59 -0800 (PST)
Date: Wed, 02 Dec 2026 17:29:56 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, dennis@kernel.org, tj@kernel.org,
	cl@gentwo.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
	martin.lau@linux.dev, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
	declarations
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
	<20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Message-ID: <axDGFLDgI4ZktCmB@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: esgxx65cgb13xeyyp43zxu33hw8bj5hx
X-Rspamd-Queue-Id: 282E7C0008
X-HE-Tag: 1796261401-993474
X-HE-Meta: U2FsdGVkX180s0X20z2eT+5icaxz9v+GbmgkjTixs6bH30A3iqg8NQ3e+ylaQoj0vKT5oD5QzaaoNLtueIP/QEIxHPd8CTbl4q3NpHxVqf8KFDeL+bVA53Mdq8Lbyz9URHipox7JEP//sOXXdg3bfa8uociCgrTV2WhVnvOQojhPSRX/Oi2VZ43ibJPYSQQOL6whCdmYLEAPDDT2AOQUkQQrGPxWG2KNeECnuRJ29C+hoDsn8nKZSkX7wlyEeWHleAmZ9IY5bANnTGEm7XR2+nZVXGGp0EXg6/9hQL5jhMgbNEojB5AFJqpU77b5gUJzfo+lyVevlAJyYQ8ZQ8PjTpbaPDrRtzxZ1ewir2+4S8JUNIsZ1QwkUB2njiWpz35IOSse/L1bgACGbhS3NMyxlTHoJIX5Sx90PYwhg+cKtceKHl6L1xYtMqhH2/f6eR44ROkbEKGKDOBBLNQgfSLTi7NOPBtP0f9buG7Qz89Mg4ecpcsheFn//GsL5EqyLXYL+kBPfFoVdaR7ukd/vm/+zeD/Vw6gsexnDABgLnkRl8ji3HGPPYjazAiwgiSi9o471njFrKGTcxTlsZcV8FfTWyXvXmeMZP9Wt24VF/F1EibBWpEQ+8tve8SykkRu+tQcShC/bOXqRLdp+7yuHOn4StRwn864bTV91LdQbsOpH1H3J0FVuNCnkYz2U6CZfDO7S8o9sdCOfs4bpEMVCp2SwSDeQ2pDcP28xOuiinrprE1KNUpLgEUGpBcDrdohVzOXk+pPi0cmoNu/6IewhJqsa5imTBL2YFuVL52yC2jOvNEXuJlNrHo/K1GC3/Uny69zOt2bg6eIrwaYETzc4OgaRwORqQ0h1DVjZG9MKZxUQjWa5UFG4pt8o6PPa7/VxmaQyRg1P8LKB4i63ZGw1jzJaa39hwMIHPTW3nvKhSnh8O8DFvKUUx8UkMDFh8+c8SHWXahIA4X8bshRrdyviDt
 N6Z/2qFv
 Mj+Fc5S0u4nN9BrvJiECaiSilod60WMChBa0l17hrvEmL0DRsp0xI80rK2ZW8VuguUbWT898EfcaMO33HW3z/U+E7IZmgMupLL6WdhZvmve/2AKmy5sAkKGeRxG+sjzdGV0OUMTPSQ4BVHfrGQWTQh5kUkzB8cOQ/NiLpWtIbnayR3I967pHFEuBGzr4iMsPtoNHLXG3csgmpW89NIUSvtZ+8YwfGyPq9Poa3m7Jp6gOvP8352CLHyslViFElaazWpbHvrM+ekW+87Si7dB4r7JLW+iz2G0XJ12j2tZ7xweEKC5YVx/lovoNryVHWtCbb1eGITSGcU0JyqOnIHlRbmd/c4lBoPTJ5APvyw/CHnxnqLR3B0ayGcurY4mjcEY1zfDW7AghpGAO/jVqYVokFAD+Nzw2qgb2GEmqrRIp7LBkugGmEqOSgzW9hK/NTTai4SjRYZrf2pnMcLTY2EI2m4sKTCYU1PxqZ/3V2CwUtjZfbjoPEhfE/VQFnHSZ14ecG+vCZ6BSOHmKqDPenyICVUuwkBWY3+nyFfvOivEuNfUaSZmgZ0giZkE9uoAkKt8CKLj2x1fiAGgpeneMqQ2CNc+pmrsQSRRgkZNp0TN7vac2di52ZhZt5EtivL5+4SsMQ2E6gSAueWqiFA7ZUP4sljYnj8wJD61Wun7pDHGm7SYK+GjsDvA7mG1d5aZZ4n7CqiZu2a7BIveBzQLsyhVRV3N+lUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Andrew Morton writes:
>otoh, Chris had a good look at the previous version so that and a few
>weeks of -next exposure is enough.

Just to confirm for everyone on the thread, as far as I can tell v2 is
identical to v1's first patch, so my trailers are still valid. But if I
missed something please feel free to let me know.

Thanks!

Chris

