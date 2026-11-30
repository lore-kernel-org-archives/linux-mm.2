Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 947C4606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Ff5sw3
Received: by kanga.kvack.org (Postfix)
	id 984BC6B05B0; Sun, 29 Nov 2026 21:09:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 935E36B05B1; Sun, 29 Nov 2026 21:09:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 824466B05B2; Sun, 29 Nov 2026 21:09:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 59B306B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:09:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DB9BEA0951
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:09:16 +0000 (UTC)
X-FDA: 85490153112.13.B714BCC
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	by imf28.hostedemail.com (Postfix) with ESMTP id 19DF1C000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:09:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N4Ff5sw3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.215.174 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796004555;
	b=eqxugKvECNqK5D37+c7CLX14wmw475ePnT+1anxZ65AUBbZa0T5vYyTY3ibNkt9Y/dIlHb
	4bFoaw3pdMreCo6kTGDz0G8z3JR9fFmF9byxuFvy78S0aJsC3FCz/t0XZwHhbg1hfewMtc
	2H9hJd8b0DK+jV/qpmBjQS72JIiRsfU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796004555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
	b=XKMfBQxmJDVrXMfbR+FwFCHRvhtiTozewsQ/GGAeu7e4PZUb/XuJqyw0+C/WudS/whejhQ
	+tNww7UJWde0FyMrg6b3wpqt0C81eAR3i2w7aYJkqZ3QNnYB7WmZ5wQnuS6uhGWlaKNo9M
	jkjn5C+K7yS80nByPtujyBVA9gx/oWA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N4Ff5sw3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.215.174 as permitted sender) smtp.mailfrom=evanfengff@gmail.com
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso4825387a12.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004554; x=1796609354; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
        b=N4Ff5sw3I1/fPvQaRjwFTDn5WKJc23HE37MrjyFQnyJ2S7j/TmMXl64i/xeywQBQH5
         Qtsi6FE8lI5IBQk36IVDZ6ZEdzVsHlU9h3VqVDzD2h6GYNVT/z2JH4YiGV6AQf3ejCdA
         07/H1UUni+pU3EDY6uJhY4kDmG5Y7rki4e50o/pyK4/GaqdVVg00bLqOtgfqW8R4bDbe
         K5xyovauE/nF0JmOBU4Q4TasoTYALFjRObgCY9WTVPBPEb0qhsXhwXpgFjlcI0sG8lWC
         UOj3sc79pTRQgqD19cyTRPwRL/NQsibA7uX+N8Up2qzUM89o/0OKbkZ/mCeHlyDb7rNE
         cvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004554; x=1796609354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
        b=dNu2+RSRJH0EgzCk5zDWBWeG4clJkR9XrAdRCqmUxvKiK1y+w0R+zhOkxkibMFz2R8
         xjMyF3SNUFE7j7rdKMk54AZY8QtxcElHbt9B8DHL3aOgIq6M4YIy/u9+D68uk4Of6iyw
         7GXcLKDN4hm6x54D5QnMkD29w1W+kTQseFxBDsLgcG+AHAz9g1ueaX3XMvwOWYGBtwjt
         79W1472wmDA4+f+E5BbMrvcWKoaKygH70kFK88le0boQG4lCWcilSxWT1G07uUiy0hto
         XicgQ2DLqe+o6UmJ/7Nc91FI2ItujM3JFLX8Po9pv2fTQ/Zs9MvH8j+/d4SNJLIpBN26
         knFg==
X-Forwarded-Encrypted: i=1; AL+hErHDE2CY59KDeu5KLvmPEATVJMPc5Q9U4fKsWTyNuEA8i/uw1YIuN+1ltTta+vjICBfdoPSDxSy8dw==@kvack.org
X-Gm-Message-State: APuU4Z9OIlUSv3oLeTP3rqeS12FY6lYB3OLzWt7JB3XbEpmZBBEf1yyi
	7xlvSqmwtwpopT9nv87ag7ama/FYkHeMVEX0/Nz1JrG2yilyNX/Ieauh
X-Gm-Gg: AZFdTZc9cd6qaUcTDByfzMtDXMnWY+JmQzkrgSptfTOqkRDYqHYRxTeY6HeBC1cxJbI
	AB/gogZ/rCIfvTDGpmrAzCQIFWvWvhu1Nd6FBg+8Fz1dgALtb0CfB3l5DlBfLn8EsbiwyDL2pQx
	O8OdA5PKDK8jo4ngvGnS7lTX1ciJPUH9If8blzg93bUpWSyP1sWNPoI6DsiJRH2+RadE90TBGQf
	QnBr/E4baok1GBU45WFEi/bXEKt6EUjf5IzVkIxI9XwLRWGVcwVuWZsrV3ojFisu8VPtAFoHTk8
	6wJ86PLGsEt0W/pJXLXhAR+pLcazssoQkP+Q5VP41PqA18Z2OHdtGz8vGf3s9EIZYEHNLUYPdwD
	lPyWLMvxXghlYQS5RTmZmeU71Zeyu5x4gzcQBSL+pWdjbtA2NI/4OwUqB51Zta4u7n2Kp3VXorr
	Mo4hNKooenhXb0I00Ug576tZsA6XrA1p4399ucYHo1/siRKXbvEBZrLZ2cz4ZT26Yc5YyQYq3Xb
	t1TPVoMUgDIz2um/+mntXTIi6XCoIgfwfkEoIXWFNG2V2Wl4h3/Te3i6oAgDEIhOAZ9UvsoLLB8
	UoXIw/68/D4d32oV34qDZdNrkfb74WLnzPGsppOzFUX+B7rLfK70mMzmZIsneW6rOb6L8pCxAwB
	biAe/8G9N+rGH0vTPTAEbu88XRPTrOFDjidooe1TEFFHqG611DdAw0jKartuPpwh/ZGewGTCN
X-Received: by 2002:a05:6a21:38e:b0:3e2:9025:5c50 with SMTP id adf61e73a8af0-4014d25486bmr38520300637.24.1796004553729;
        Sun, 29 Nov 2026 18:09:13 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm15158914a12.29.2026.11.29.18.09.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:09:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: escape the space in the mpol mount option
Date: Sun, 29 Nov 2026 18:09:05 -0800
Message-Id: <20261130020905.79031-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
References: <20261128233747.60722-1-evanfengff@gmail.com> <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 19DF1C000C
X-Stat-Signature: mrrb4donhxmcfttngts9d5d6zqmd7eps
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796004554-728155
X-HE-Meta: U2FsdGVkX18tYNJlx21bCcd9BTEPSfnv/n9qCiQsS7VS6zOgizihaEst02r9AUVayED96bTLqBj+Ih3p0tKqcsjTW4I5P8WoBk3PuSN+Xijd/SBYmhar0grDg2XEY9GCFwMvO1i1Uhva1dU1fNp/sczPIShIX/iJLZx1R4g5dAeR/BnYxt9K+YUHwAyNdKVe3kOP9dHvt6q1Tg7CbM42fGY7xJh5yNblmVyZ/rWuvQ41hMoAsshd/LlYmi0RECKDAa7uXdPHJZ2/ZCwbmNW8OCVHJ2QCj/jI0l6lRl+ackt7oSHF9Ul2uNqYtjtimcWvSDFOJvWb2YmVp8W2O/VlAI/3Pp0aLxKXpZoZCk3Xc+Fk6Ka4Yop+GwI9GJXnXqoI/9y/RUpg/QiCeJX9skLLYrMGk2kDCiHDby6AjwQZSGMuBwAmhw42tT5oeICb+lxzvigXbUOwOyRGx1gUErqx6MIsFz6t/eal/6BiwPEIMcPWWR2IOGAvKzVZLZDvp7exOeNOVOvrxzNpL/zQoF/sFfyBJ/7bh9c/by4I9jhLYapnapPRiz5WNVm56VlfJsKcZOfUV+OyDjVmX6URTuL9cldOJoMoZtITjobRtj1h41YM6VeGE8aFLgqdAgCQGulCiZ7A7fAjpI2+/kJ6/E9MHd/fZw89dYqwNTqYEhzE5ITAZ7JBRuGMI0AX8Bc9S5fZz3+FX0Wl/hoP6DBxHpxnhK1J3d/Ph654SNpgxaiM5rs6ugkG3ZW9Pww/ZKK5jYqAwVjGjZMtG9FRvtUYqU2cKkyVSYekBEMPHLv/TJn7RsvvV+SN3/X1DN2TzUtYvNRHiNnggj1jAzIgcq3yL+x0l3v17R+5WMSZREUACYDHW7bscJ4iLlSnXd8RLfpkFMJqrk+c3WvE3bOAtzncND2VWbA961vOYf1+Vi+F8VR094o0R6YPvTu5awqMbkUJLSy0RaE22gTxCwCSnyVRzQ6
 t1gd7KLQ
 jGCh6xMIgdYOPBjYnCmukJCnUc4PHNH99kL/7ytWFMEDnP04V0HNLtWWE4qpllsyaeLKypx9PnsHiWoh1XLV4EzUteoh5AV9lBBHrvGE5b+rEzn7BN51hGPHOZ6ClwJXMOyib9vJnoRQorWO6gCEaO1IAR+w1yZ0mbL1iLe0RHNl9oKE2Uh/AFys7FrRYTgPd5ShhfYsFDgzNx1pw02YudV9qxCgypgjFrU/qDwO5IH1EYtTIwd/8AGZrJbaQyLKpDG6lSgiVwqGPPh89ahwHMPLE5NhFk0aJjKpG7GFFV0+ZZbPS7RfFzoG0O7KWlHkA5JzmB41qaUi8jH1QcZGvW/++9xLNXs1oISNZ73siKsJHyIf65+hWhclDKjWD9XL00F+xRD2cgE5+CTYNYvgIqYrcaL4nStxaGVN5XppEpXVnjZTndWP/p3zPKIuEVAPRkzZ3wquRPDvaoPi3qBFhkuozxcQPT8ZP9R1ZluhQrdAdnVSUuxHegG0vCQYP7AOiDv3oge7M+5pW2lElkZOYHPH4a3p9nq8xm2deuF43BPOYb0p6wyvemWcz70efRgTKRtCV4dbO9oJ0DzNL0qJn+9Mbc5PQ/WUeufNlToscUXmpM7YfIRb/cyh7UVk2sb/KFCf62yvUd3Enc6IVAJrpWwD4YRWf9lS2KvVz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 18:13:19 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> >   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>
> what's in /proc mounts at this point?

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0

That is seven fields where six are expected. findmnt and getmntent()
stop at the space, so the options they return end in "mpol=prefer".

> and what does /proc/mounts look like after making this change?

After the mount:

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0

After the remount with size=128M:

  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=prefer\040(many):0-1 0 0

findmnt and getmntent() decode the \040, and the options they return
end in "mpol=prefer (many):0-1".

I can send a v2 with these lines in the changelog if you prefer.

Thanks,
Yifan

