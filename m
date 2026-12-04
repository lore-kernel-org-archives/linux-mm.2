Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 090ED606A680
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ikk6A3Rn
Received: by kanga.kvack.org (Postfix)
	id 25EEC6B05BE; Fri,  4 Dec 2026 04:31:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20FD66B05BF; Fri,  4 Dec 2026 04:31:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FEFF6B05C0; Fri,  4 Dec 2026 04:31:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E179F6B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:31:15 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7EDD41C35EC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:31:15 +0000 (UTC)
X-FDA: 85505782110.09.A21D1CE
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id 954C316000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:31:13 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ikk6A3Rn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376673;
	b=4jKSgmATTyaqdITZ9Wge4t+8rLGMNkLEO2M5pB4WDAOWzdPpNVuQDSjpt5jYLhhuYQSQL0
	RQm1kT4kT3a0Pl09tIsDYYzATfIZeXyneNpxzDwLZZl5vFCR5NAJvXHMu4iGi4eFi3IM3B
	RLyWxKC2X7ecsHz/WB5fIlR5tvtMWqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
	b=d3lg0j2TBzm9z7O0BYrKcAZgv24c0YAnwGsprC49oelg03mMmcP2l0OezZmJetu/WSk+MU
	ZnTxUvtYHd6VJI17xcHxMawZDjqBX8vLkACodezXqZkq3nXw+pO4lwpwXVscClhmSKFaZM
	KtnkRgZX/4LcaL5cRQ+0VgazZ/++Rrg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ikk6A3Rn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso7685275e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376672; x=1796981472; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=Ikk6A3RnwCGM40/iMPagA3H6j0Akm8Jt/aLlHcFw+ATIZGtiSmBi5qrZq3iEsEhrip
         lLp7sVqZzT3YEMCxnFXp39Vv4UlAEjcwKAaRB5P31N5YbDTRsTaGOqHG9xzWNLOt65pV
         f7d0TAJwflnMHWq6z6sDv4mTFxFBSwes0w9DGHNLiDDRK4jzmoY55sMFkEwZ2azvoLoV
         oz3cRiWeQR5FpEUdbjFjHofQ7yM7LoKHhme0pX3gdv7Nk+w4X3hrbKbmJyRT1HoGcHjn
         r6ahHqi9bX6SuUKDLIWo/xNsS1caAX7QigkOgDcHOpyNCKob+K0cne8urS1Dt9dJNyk/
         uomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376672; x=1796981472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=d3y0/fbPYQ0XtjzHIT19cTdBY10to/KRVbHgY0jod+Kw8BOc2XksDb4in0Xkl7DyPe
         Y5wM8k2tpRLGaRk95qoaeTW3yfyjQbgU+yUBGgpjeRBLEhC9Hboq+aCcbPzllnb4HwVI
         1EhB2AqoKtC2eItHzf61wto8tT2tclEmz/hTRWIUtSbuhW9ePhamLQ1iZCYmiY54Z8HX
         eKnSGfW8JIVAd9wxhdN5rbUXTqsi7K0cP0x2awVNIBsRDOFrb2gpS/VwhabXbmlJS4aR
         6RNqkQnZklrlu1C8Erba9u6qIpk2sT+s7qPDbfxl0jbUYfd3mWwx7u3hZbiDUjg2X945
         MYYw==
X-Forwarded-Encrypted: i=1; AL+hErHjFnuGJHUUBcwAcaxRyrF8eI46MBLeTdc2TSZsmWTMwco5aU4ZJbrrtF0NtzGGJkapNBhXWDdI+g==@kvack.org
X-Gm-Message-State: APuU4Z/KngBoQYDDbF/Ut9T8nx8yDjLvjdZEi56nANUJodfEqRC4E7LT
	xLDwCF4oNsBG70eqXS/0fxu8vww5nmhdaIWmer8K41r42tGdPvhKeiuN
X-Gm-Gg: AZFdTZcSL/fED5O2WDyBNsdeRmGTblwiUqhMhXihyn2AUA4zOaf2xUlfgA9tE+/sOQe
	RtJOvDBPDIuAd3Bgi1RjWsH3lsYCA57xcuK2TbrinlNfyb5sWwSveLrnreYAC2l6UhPJRpJmm2n
	JU2a/7Yq96qL5q9XUOQu5qK6v5BTZMnVi50fgT4AoVjRodmom/53niSVo5AKey4vxfJbOVk7mnF
	fv+GXfKTtuDCk8qvimVDJMotMMyp+03XjsaYyIo/bHGtImDO25FVtJefOXyf0P8akFtvoUAOfQT
	FT5oxKJencfN40Z8Em2qgKivMwZB6Yb/RmBPRK3vumkOrDKArlP/J40nvIclz3Mo2VfOW5PyhbV
	lbiVNKiXwXvl+iHGmebJOwY/LI3MCalABp1XemqwNquzvEiZoXw5iicF23P87TLbpqiMPub871a
	6Ly15pTK4mHlYn1v5W0Zg3gun+UM/37y/ryvmRrzEGUF/pXhxz5KuYYuM3bWhRbPQ5z6yN57qm3
	Hw0IVh+vTDHLBIG3di4v3ULL+TX+UapZSY09vicxul0gBfVDZ020w7WiWdAqAzUIX8T91pX1mxg
	DoeOmWz3o8AiwylNJpM5/YREbWdgxP9FKUFY23Ul2ywEb7FH25prjCY=
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr23786325e9.25.1796376672195;
        Fri, 04 Dec 2026 01:31:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm135537725e9.1.2026.12.04.01.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:31:11 -0800 (PST)
Message-ID: <f29dc862-c902-4da2-a2b0-34c7b51f3b1c@gmail.com>
Date: Fri, 4 Dec 2026 10:31:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wbn1rkb6wyhpdmbrocpo36bhwzib19hq
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 954C316000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796376673-781085
X-HE-Meta: U2FsdGVkX1/A2T/wdjO0e8x42N8wEFHhezhwppW1RiOUjJn748nas/QbyLU37fCTtWqAcLKntnRuPKqRN+lDW3qrElI0HiN8Gru562/VHpoarcQh/+M3Zn+MpgYW76JTrAfK8QF6f5sFzOts4ProK8mpw+6htzymrv3d9D+gndduH0hayDVd2UTaZs6cL58TQ2/ELcgctVdvnX8UXQLk8DFeH13oPp9lcNDRzWMzSRFeEnmy+GiRhR2dNaFWhli5/IYMcFApHSjpuJSlPWlIhvSFxlFvSQmDs5xuvQqK5IM0nWTeMtVpOeLcgE+yQwy5EP32ULwGK6BH5vJKlSfuWHJ3xvZ7QYOssYVGdStUdCc3RReQcv85kKlvbDnPOs4elW2q+W5yosdzqXHr9WKsNScf8a+9p6lHo+tWjN2E3ZS/AqL2/fpbWGmWLqNcBcfs0oY3WRZLUeRXSdBmY5NmmBKOdBB3mBnD/exWLopn8Mn0qVvzfSEDXysEvosysdJmKRyajE/z6yV5VeAxZm7Sh8tpgb5Jj+kwwz/ztjfNDqIgItYAg7Emfcztd2IOjkgeLMWT99aU/bORv07tXtgrl628HvQJMeoxAq3tivymJQEp+ZyhK5Z/9kFxvDP+7sMlmH4bVmA1gcLg1oetBDpwvA6od+VcAnsQJcfnaegcmAD3sKviA7Tid1PkylGVCQ6f7AdrxH/PEpziNeJv2tu2vXT/+98nEqzUoFzT6JfnDBuYPSq3DxtbZD3gniDJXnV8AqT18fYjQaZQiW7RlTNHl5MHD7KzB7GUSuicF/jJ/AxxOD+Z4U7EoaAmTbMMhLVC0FJ5BZ3DHU983M6uRL0QJegDCCfXV2evlJyCPyVnpIf8FW2O0hP62hNyqiSDjm1Jvs+KHLiEKjaVGEIStpp3vLV3D04x5LypOD3GABfIRr2sWBwkNZnh/h1DuaBJX0JLrFn3YVrMVwFq099dh6r
 KrezGGMY
 cGxMSofmfRgTgqdLVuFtz9sq5OdQlKAEf8ckEq5mqHtpkfnb4yzZEJvxLeub3rRBBZ7nUav2SeZxY0KO3Rq91CKCkz95KBoWCiHaqZxBBY2u4FuISkU92vhSdhp9UP/2B5MBmb14fC08bA+VfCI2HVAnTx6rpzXlxtVXxPYURf93j1517+gHgcX+eTfoXpAOHzyn17QVeqDW97j6h38Fqffv7L7OiF9toTIjUs8Py0iSK4vM9L+5F6Ozv+pwRatmmxf0Y4hVBC/b9Dg7+aytT4zBMxiu+6Y17mQWBFww469F0yPtZpyi2FZranrpBQ2+qLS7L5KtY1ZXr/y35wAArTRkTn9d6Vwhd3TSTgxh4jQQLjki+e7z1YErunBq8crMNGJ9QnwpW761y9MlIh/qX66xWtoh5ifuNzGZK73DVqPfUlq4sWPD/lyHcZiaNMw5iU6+3DVqyBaAGoV1BTLZeNHGDwQ2b52J9xD5c9V/7WyVfX/tNqPmFN+vvoJ9jr/+4huh65FmaC+4T0teZebpCK2vjDUKsApcm89lBCnBSmIxA7KDGKCLWXpipQ3FTcg883qxzLXvWQ7aZzx0ozTbOB2z92DNmo2BkBAh3bbZ2PyJ3wO+r9MI0dH6GFByV47r1sByYZREX1OHQFheXGiXmLAfhcHPkaTiYV1rFJMqIJKx7LB+/a9Ns2uTmt/HY19M32Bv5Zzaj+banZAXqqIG3iUJtwl9MSV9ldWG7PN4r9cysF4WMYl6fh/62R61R40xDcxV2yJ/5rnK4At7PmBT4JTXPJ2uw7tawCLSpv8bLGbuFDnxIJ8laQV+HJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
> present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
> PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
> the move.
> 
> It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
> marked soft-dirty.
> 
> Mark the moved zero page PTE soft-dirty as well.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

