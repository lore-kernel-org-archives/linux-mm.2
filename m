Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8CBC606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfUZIm1E
Received: by kanga.kvack.org (Postfix)
	id C2D586B05B1; Wed,  2 Dec 2026 20:51:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C04C26B05B2; Wed,  2 Dec 2026 20:51:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B41BC6B05B3; Wed,  2 Dec 2026 20:51:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 80CF56B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:51:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9FBAE80303
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:51:45 +0000 (UTC)
X-FDA: 85500995370.28.3A7C9F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id C16B820004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:51:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfUZIm1E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796262703;
	b=l70SbdF5qcyAn30eFK9Y8Oin9cuIWXfeOAaI1zNip/mUp18zn6VCRBEYK/OHlAEoqn6/Fq
	3tT8vF65Y7RVDEcwlAGSfE6TUVYJm+hpDT3pMkF9/C8NGdYx2TtYN58ZXkFCIavNy0PZ+V
	mG3OxhoKq4YJxBoS4YgDY50rf8u8Bms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796262703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ewbud7oJ8wlGQC7t7L/+VW5GiySS3I6Zi6yKM9CbRPM=;
	b=WD/O3ReP/ATjTJgfWWBbJXhxtiH6AqlrQm6jhzwOT0JT3ZOKkOX5+HL6b4BedgbzoMzHeu
	5dMJl52w+1Ula+jJh5+mz/WuHXOlrp+a7QfLtvWFkp1brMeyHxwV//0fTXn9hdiQr1eYMM
	EB7EoCm3BCr64F7hkYK0PSODII5PTDM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfUZIm1E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3498C457C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:51:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF631F00936
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262702;
	bh=ewbud7oJ8wlGQC7t7L/+VW5GiySS3I6Zi6yKM9CbRPM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jfUZIm1E+gaQesYoavgWuO3+kEnTsPGNXkKNx/lWpsAi/hAp6s52epUckmP3WhL9M
	 +PkBXNxWy4nQaJeePGu4TGIqZyUtpvXo3BNg8GyGjmuTIZ3t2mE40IvYMhgVOpDe3V
	 vqeR/8Ruk9wlXl3YLoRkG9ZjVEusOg589nqYlmlA9MHfEiQK11NxrgQVkaO31GyxiY
	 AZHKOrAyxksSxsr7krmZjDs5Cs0NZk5GZFJdE85Ve3rquj0sDiQCnuNOhxQLHNtms6
	 QvnZNUEyht0L0g8JUC6Z9l17XkhjgBekHSsOcpXac+wh4DFxvIr5FHO4P1VWOQ3dfu
	 dfO089LoSG0JQ==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5235be7be9so235239366b.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:51:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVHkEb208BgRru1a6HiCTReYHTgXUuy3+ndTZMxJDOXMgy8G2pJl/NnodsdXSIpONLYBAy5clgag==@kvack.org
X-Gm-Message-State: APuU4Z9ngXIW9kVFF9oC/EBwL7ZnEkz4obhKEfFcOrMYTkCSTYJolQLW
	hg1Ro6DLaOM/tz563IEGLBXsjnQQxaOvj2sCEeDrjQ7FdASP/ITa6xLZrX8rnehuz6qWF/hMaGw
	uVXN3suqnTjN+7kt5h6tsbNtg1ZNK39GdHTr3Ffnf+g==
X-Received: by 2002:a17:906:1b45:b0:c4c:f85f:aa2b with SMTP id
 a640c23a62f3a-c513a817fc7mr2456074966b.24.1796262700940; Wed, 02 Dec 2026
 17:51:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
In-Reply-To: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 17:51:26 -0800
X-Gmail-Original-Message-ID: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
X-Gm-Features: Aa3M54ry3uQTrEwZKoPbwbhRiOunbFn6CqDbibvIE3vfq9gr3x-thN1byTU_8xA
Message-ID: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: C16B820004
X-Stat-Signature: q7fysepuxjprpa4xeoqjp6zhn8s51jx3
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796262703-761182
X-HE-Meta: U2FsdGVkX18g2SDTpIH5BAa8zrga5iqynxtj3mED13r6g9+a/fYRV/ufbAB5nb6FX4CXEp1GL9DDwDxk7BlpOwuY8IQDDO2/+lmv4p12emNDb1cU6oHiYv2o4wXc7pM5ImH+o/pjWk1WjyWFYKYLyNIKA2vWG8YfvW6npK9gIm8Qhxn5rP7667m+SslCcIlQkWrVlY+MpkZ4Lsi+7FMR7K38LMjQaYt2jHMLRGBaV2vEHZUhbUowJLFrLY2vE4r04eizago0vu9uwU1rbIsDDZlneEeYn1scUt914om0HIo5xrrdPp0Ko+uEkr7EyviIdVrhCJuA+yiw8G6j1blZnDq16+H4V0bxxr2PQXTntGPuqJ1cMoYBuqmjUVTJsNA+CCXdAhVbQN7tKJsdk2HYfyRc0+AywJAsQaRJMfjJ0/6tWH0K5V1txugQLIeWkn3lOGwtUzpW/QhsUxVWZpwspE+tN0jlWTN8NGML9LcKXtHXb1P5dMxgABkVoeXOARvW2P4W1p/yVZR+dS9BsQfWHgRBx7ZcJxsGZ9S2+MEY9RF40b47qQYhUTffPsEZpD+l7xJ/qGTIkcc7IORNmahVdL74I3qbnN0NzUyBYxJlP1KrmW/PxwTxhqwo8Q6mw+KuFDmEG5dfSOA4+DUNkfLelPAoPp9bBV5kIpn9SZFTLpJYCzdaElblUbxWOjo+P7g6zDiM+aiy456u/7tO3P3WVgqYleP0GuUjUT5UgXn+wwX6X0YuJNKOoZ4vJo+Xv7y1vlh5Hb9UJ11ewiLUdnFZO3Ztx9WHQN90hrJcvuyWpjNEclNzA1rOV+sXu4Na6D9VZcQ1bLVezQFvFC4uIIe2CWz06JLfNCkJMfOJkBpcUoEEIWfYqAJm3XHExKaV9CyW+dC3OIdiJ/Je4x69JwpsSfDVVRhG32hJ9h/w7TZQmU1HiasA6DdzaJNL39aQJm6tDg+Ant7532/LVyfX7zE
 WzhLhdoi
 XrpQnsH/8kQ17vWvO9YDieK9xhDsupumXBw4HuGiP/0kmyY9dfeZ0qVByvSQcd3RmHMXXWLaQShlKoNhm9n09eK+EWiRBgpnIIzjhHc1rEDsmdn2wg43nH+EOTtDmaunvYJToD7WRtax9z2NuToBJS11scUUbhBQq8Rqajw1mt+u8oLXEg2OmBl2nWYlillDq7slQl/2VyC3O/200uNriZUR57IWFvuCXwoTA/+bN3AsmaBsGi9uHhp3fZzAkzAdOK6KHJbWFRo+4VNu17JYbPuBII3xcHBSAGiL077asnHj+IqQNjGZTTsAtfBsYUs7T/mhGyM0QvYZyjrRLnPTig1JKQmgvv40VuOhVVt49OL2EGWBzkpD+Gq/FXYsxMWCk/CbAzwKWPws6IXmUaa7NydTRzrTIqxiq86gQ0E+1yu9/cSBiXLvouXMs9fOGsX8biH6gyGSGlAoCE9m5Ze5DRqA8pgscqj01ap6iMfK8qER5FgqKN5q7HT4Q/z1KNQ84KLAt+57QltebRrWzzQCrg712pxnkUFtlHHtl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wrot=
e:
> I think we still need to go through the swapcache to synchronize
> incoming page faults on the writeback page, otherwise we could end up
> with 2 copies of the page, right?

The incoming page fault is still using the current swap cache part. So
two page faults are fine there.  The write back is using a different
folio not insert into the swap cache.  However the folio being written
back is not visible to the process so that is fine. The page fault
data will load from the zswap entry into the swap cache.

Chris

