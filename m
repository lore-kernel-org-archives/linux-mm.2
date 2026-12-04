Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56747606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L3KApSj1
Received: by kanga.kvack.org (Postfix)
	id 20ABD6B00EF; Fri,  4 Dec 2026 02:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E35B6B05B4; Fri,  4 Dec 2026 02:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F8E06B05C4; Fri,  4 Dec 2026 02:46:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EBBA16B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:46:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7B9E6C029B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:46:58 +0000 (UTC)
X-FDA: 85505519316.20.6B8A4C1
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 932F340009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:46:56 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=L3KApSj1;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370416;
	b=DCIc419iVhVnHWwWcWIsCHRvuP+LqhOIpb3bM0Byw8o04ksIryvvq3WWze49f76gym1f3R
	3hPtOyrByg3KS3Pkuo6grZn4mfQ6vPIlPKh7i1H9LseHuU7gEpdr828lxZ3nMEEk0liClr
	7IJu3SLWsIsncjv3SUxVwn5KeXNSJDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
	b=zV756nnxSRJVW6+XALylnJGvs+LXSCYPksRlfSw4by32a8HIPDl7pxxej9Nl0v2WtjtC0e
	VXsEA9btsxVUgQodQNZTddeBnUr2zf9lUNR1ZRgQq6GvqGOx0I/RUxm+3fA4eXv8dOtWlq
	VFJg75eUgDvC/nULv7WkR2EBFbOjKxM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=L3KApSj1;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5981c4834so5877537b3.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796370415; x=1796975215; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=L3KApSj1lMQ14Xl1L1WeDXZBJY7Rf/QDiSQeybLVzG2LKQex/v8TM2G8KbcFBm6j0W
         6MGaVJy6icaKA8+oKO1HYH9XYKUkwxa63VNI8loCyRmEuhVl2I0zCnl2RHVCqxImp7PO
         jiuUjvk8C1qtfh+lsbLiJuILkTgWW3Morxcso=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370415; x=1796975215;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=o7t3hq4pPYkGbRaH/djvnS3u7mhM0pOaEtExd3Zr0i64Vcw9N4EOMNE83deVSulGwl
         TOFHxWCdou+GWv3ABMCczL8saL/K6x+ZGZ7JWCO1zAFA7V++0PVlKK+9T1V+Gh1ReSPB
         PM247m6xTGfFVATf/hB+yVQsSoeOwUd4swOcDtZ+wD9CKot/sFJU59HzqaQll2xucrk5
         QWMplMINCHcbVneUQE78xdfWFRvimUp0QA6c2pZAfQlVrf3V4DJs3AAg/e46v8+QzBp2
         6ms0WeghOf5D3uOsIQCEFXq2edmrb6yK+48loJTiEfQLSpU2R2u8SvgnIkpN0j/m1vhK
         kcTA==
X-Forwarded-Encrypted: i=1; AL+hErFtS/6y/e4eV77jBRL4kp8jFDxk8hbPNMqXqyrJQTkZBQcqibIpAzX2JCXvsZoFPH8Bxaibc6GWuw==@kvack.org
X-Gm-Message-State: AB4q+uHDzrkHZ6Dr0RxFCmfFvAsemjAs+PATCWrPOk9n4Q756Kg3AqWZ
	ul3MRR9cfWnLhShULtDsm98fEfQBWOc4eJ+YOtZTNvJ8aUG7ajRB/5F3f+cEGo50fkk=
X-Gm-Gg: AZFdTZcTqm2Gdv2FHEo1IOLr2Uvs6AiGojVx9SmZgqHAleOofLwQl7HN4Eo4zn+hmkh
	FkTMHFF34znnhKYXwjyN3IMmLEXxB/HmGKmg4sI2hBCbN8bJulKsp451C5MdOJZZD6hak3/bAH5
	vH/ffEZL39sRQzWvWuWlXdUii29iuOpjTfl0z/KVfha/wLQxPcy88nA1mwQT/3ODTN+3YjxA2OM
	bnH3uot1tBeVvHcnXUVD/Tbvwrwdlrlq7MFbnGezTnpgZlA/2rL5ENzsr53LIntmpF/1mIY/Woy
	kYcsW4rOrmKDKhbJeBDeljLSNbw5n/81hQfEFqSj8RE7k7RnhvhI9a7Q6OKqlrNqv0hNGRnkdqA
	jVbBTRz1tPFyaK2sSMOpbdbGUGFcUbG/u5N9VXZPeWxSetcR5GgHMnQDiSvgWJKG2d76yMjg4R5
	crG4lRqjtJ20gu0bnTyH7rx7KDEAND5pcWVoJhRIUniGXjjOhs68en5yzyvcn/Nn7Fjr9z+6tq2
	qRa2vZDp+RIQVMDcAhyW6W5drSE9ijf+JUfOD9bifyac+azKmywQt6RSx02uSRtAFWz8cOfblBs
	oTkNOcNevg1HkAkZFkb1EwJ5sXEh9Wa7KIzx2fI8p1AqxalMhd/ETaE1DTddvnWc2gN219maM7S
	78AN7V58sm7C9lx0utPYrpOfhAbx+dxT6lMXU83/jyEEJXkYhDBNP9Xknk5ABCpQ7mAy2qx3Fly
	HiIJ+3kNw+IMGkWv5vc8Wr+1KnY9cphOrgpkhTh+SCWPWt1+rSxrXB6SDhxG41GF0VcFnizumBc
	qNusf3bs3C0vqLhv6Ddgdc=
X-Received: by 2002:a05:690c:3384:b0:8b4:d8c6:4d93 with SMTP id 00721157ae682-8b660d4e4c7mr7492007b3.35.1796370415536;
        Thu, 03 Dec 2026 23:46:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d769a3sm6801067b3.24.2026.12.03.23.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:46:53 -0800 (PST)
Date: Thu, 03 Dec 2026 23:46:50 -0800
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com,
	david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
	chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org,
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, youngjun.park@lge.com,
	alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
Message-ID: <axJv6s63ZuvCF9Sz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 932F340009
X-Stat-Signature: ygjog9a8fxr7fwrerbxswypqgcsp97io
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796370416-76632
X-HE-Meta: U2FsdGVkX1+PmoQPmtHBh6dGQ6lyd7+UHHvBYJVOLBHZIATL2p0Sh/MirRWV4fhitmgnmM049czzPYzqLsllSzPMg89qpwEs/I+n4u1mknbsRwnu6Idq+WgtuR5xLkmK0hYa30kKD+KZC0OwQifG+NU44EcqdLGlk5tBq+CB38Ggq4gkakOjMgYoJHp/JGy42BuOTmL5hrQ9p+0U8W2HIPMMzOVdc8s54u36Et8swoDpZqMlOf9yAgjDSqPpb3u1f9YlSnG8KspSl+CSvlDDMgvRYZ+wGyraBQ8X1xU1ajGmkHmdIv8Q64XbAbweHQQznN4Zo3QN4jfG7E5Kuk/mQX5UkS5HvIR2ws+A2fHb0ApGhGxwkvfmprD92EPU1K08SmdqZj7VMHKovRZrbRSe0Azho31EVPhcdC6OqOqtWaO7MX5thC8v88vODM5CXJtCKlgVay2OMlo6n70WHBtHdIJXNDVOaNCJV2BrT5Cwe/dt13NcpEWy8tskK4w5/bZPAAkeNy8AP4LXhUKapIw0vpz9noWORinbfrqDBLCL+O8JtC2cNiqTG4hu1pimUMRxyA7p3gaplAWhitemMSPrJkkW65px0lh29lo8biBYPAcBKis7qNNPPJSUNGvxtQ5Iv/w7MXLOCR8zkhPkvK8yE21pDxdV7gum1Dmn/SIOhI/7NlQ+XuBjZg+W0tNxjYDtfm5TGkMiF1Dk9HFO/O7JPcNYJ1NehkbNXBj09cGfOU4y+njiCTWXrDxDNX4uLgoQxJEd4Z+NYEDpwGOLGHo24YfvOXF+tz0qMERvLIVZ8qIvxmU6lbbiWab85T4nNf9Oy0bx5+ICFOs6Qub8YooVcE5hxX7OlI3N/S++2ONwdMl0dYlYO5KEpLBYUW3qapVv/JLGxJYjGOofVq6KNFKEj35iSITHNfX0e1o7mCu8G/ZhCUJmu095Ti/0UB8EHRSLiMP3ZHg5le0GcrYUzm6
 tKQ8/Zkz
 eVHZZcHnCst05nqIU/0pYPEToV027xwSrcwaU6dVqsGViy1ioXsFLsmrHTrL3LW6sf+phDOHtor+xw+PNGzw6XkSd0v/Df4Hl2PGN7+PCiLQBzXv5gehtJE6Fa2uezjGNOPZ6zqf/cn1Ndw3BY+I5eTj8aVsWEYNd86qJrxNEv7mhUgvdKgiYNqpz4cWE4f5khOyW1zYa71x+HxHoIx3pXC8KR5k+Aftm3Riny+K9upSKqMODvIrtQiCSyh6/RmFGCOjbLAPbVthWtdvTFKlF/tYRo/FMTG9nPmppnEPcAN0UNYb0yWfuqiUxrvyrRFYYqNSKVwS3GjwjPgBWkXVAqvz6Nx7LQ33lGnbnfyWTP4GHbkEcUQLJARj+kQZjZ/DM6VRuHPpF0qDIq4YsDAXYOjQKt62vTxu7yO96iTG0Brxd8UfrxUnrLgZobk1vwabYDtNa/s/5pmO0gN8VWjsZpQfN+k1a/nLM7DqUPCd3QBt8Ei6g8tMMOXH59VzWJc7KNhDSsC3ZUAatKTshuZWUKYpuncH1w8ZxuwqgiviPJ2ELGg3sTTVZU/SA476HkgIeo3XFE8ERSNU6ucJWSBZafrhL6XGhSPX1Ihhd/j+oWkfLNs3AamI/S1cz6/JYZzcB0HApVcYRrOFWXLt4YJ3YaiaSU70HcbBRpTbkPTXoRdJJKNtpnbtV2yXDEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>

