Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ACBD606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe4vx/E+
Received: by kanga.kvack.org (Postfix)
	id 2547C6B00EF; Tue, 15 Dec 2026 09:19:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2060D6B05B1; Tue, 15 Dec 2026 09:19:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F60E6B05B2; Tue, 15 Dec 2026 09:19:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A13B36B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:19:49 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3BF61806FE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:19:49 +0000 (UTC)
X-FDA: 85546426098.28.BEAA868
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf15.hostedemail.com (Postfix) with ESMTP id 60E37A0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pe4vx/E+";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344387;
	b=wru5EkOhApb0X/QGjUyqdwVy6ass/d6VML7U1EePdqpS8PnLPA5LfmxIG51PPEcXqKcZ7J
	Jh2bFzODO9HLsfEOMyHTEVj76EYj2I2/uZNjpBNtBZU91vo1N5Y/F7aoSwkwgshKVHu20/
	IkwgcuBGamPdJaDeNBwSpGzLc5c1gGM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
	b=GoZYjTVlr+Mckm11lJlcHpHkjW7U2AQrqinroH51t279GELI4irhgjIMthsd2vBabvWObB
	Y6QR2qwjuwIXnay4tNvpNaF2axbMlxdKEiL5NnjjYDEUS/WHj4AvNg5WXNq5+n7EssoKNm
	G9V1VjysYCkKisTN+DCp7ab/62sZ1FE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="pe4vx/E+";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b439e37813so504344a91.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344386; x=1797949186; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=pe4vx/E+6Kxm+VRaL2zB1zv5vB9a/2iJLldDlpVt1FQITDHiaWaeX+xtW37NT/qefo
         Z9NKL6hjb2kuRtECz4f7rHZd0Qa2gFmXLywf6P4vRaqTa9OCnRl4ADfhnxht0hzUgJPv
         Tgt5qMaHowc+lfSc9upppkq+X0gg03gLRP6snRvndtuE3/oZ4pxEKpZhXYkfbAbepi+n
         9DqjWbVyt+jlxrLmZO6NOdyW+q1J+2XSTqXMI028F+WMdztbcsuqRXt4fy65Wr0zQUXo
         gnMTvRLm9Qe4ymz3owhhTBxacjQ7QtvcZ1n2NhLGKScw4MvnmsW4Yt262eM29Rls8EDG
         twTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344386; x=1797949186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=KCsR7xTDyvujpbrwdpaSuKwatWBSk2qgQ8ozt1CJgA9fIbLpxz6r+pYKETqZ5pVMqN
         /ebrbisqS6dAIoJxpkaVMOlV8eFuI/PQisb7j9o1Ij0dCMZgiJ7j5/8SoP8SY6rQiVVO
         Kb7Pth9KVYsCaJKHYBSdSNvvLZrjy+n+RLhYDCR03yY4Ps+uz8a0iOV3yTR1U0JA7/fQ
         qI5Ave/iBIyvcwhS18CUq70tit9SARJ3iWqUQtxA1l60gw0P4+ABEzqh3YwFt7IjN4ZS
         qSzVHUyWQu6UPTgfyEQUITuKIhbFzpxmIMUKQejUBHn+SevB5AgLxhJOEIBpi2DdfPHs
         SdfQ==
X-Forwarded-Encrypted: i=1; AL+hErHSpL7MkPw9e8evl/r/XN4Vcn1dsHwgeq8VAf59HODjM7ARf6I3DAcp8UU9GbN23HSxzuRc2fY6ZA==@kvack.org
X-Gm-Message-State: AB4q+uH1Crjt6KUHjuH6S8uCT9PgQ871mjSMZoifwX+E82XxxGkyU5PH
	BqWVG7kP3goY8/p9T9mdl15t1BN6OjgGOiTNSkLlsFAG84Ed7rLEnuj5
X-Gm-Gg: AZFdTZd7w/xRQEcDVTFNjnkalfLRB/APUY03tPs+hucdVcmFEPfJqWHmIs6DBvvTsc+
	Yb0qaOZGMnLsPvSGCmpgMYzCcGpN3gzoApXa7uAwFK5VBBD564GWKcd7TR3WoE3evWRJyHkXW1d
	8uDqi+iftfDWN5vpQM7YjXuCfcRwDNpmEe/KRvF10ciU75IgzEn1alMWB7x+YadC7lAoIqmVac1
	vgkewfWCyapYc45cLgB43MNAjfIHAgzA6ewRFvIOsUJsoJ3jhKvOPZ4kZ5BFQ9qrovxb76nfru7
	ZrBiEp7J/FuvPOMFvapZUt8XX+XKZoDJoKXFbPUQiqGgm0Whvnek8jWCUQD2FRxKWFzYTNb/bwl
	yh5VZPoFe2Okt75PFy6y2PrEAmlu/rn17cQF1eLqoLKtPorR3h8WihF4k5kOvw+4P04WxDS6ffv
	iPW/HiSTbEEvu0ZqhejE5RwG9hw+P04/HCJrD7G9kKLXnMtD6G7v0PD3w4JSUAMmTb6txS7I8qV
	n4emu3ZEL7J+9vbjD4BikinPSmWZxg0lTz3L/K9g9pN8pbznaUs1He2pvfYbp0yjRP8l1IUz/UM
	Dn6afkn4cQWkmj3GrgPvSs7oaCBzJpsBj2tn8Z0C681k9T4L0g==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1972311a91.20.1797344386119;
        Tue, 15 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm14301244a91.4.2026.12.15.06.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:19:45 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:19:24 +0800
Message-ID: <20261215141926.23005-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
References: <20261213005548.9685-1-dingf3ng@gmail.com> <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: rz8hx8yb4mjbk8subxmfia9am6xaaiob
X-Rspamd-Queue-Id: 60E37A0012
X-HE-Tag: 1797344387-747727
X-HE-Meta: U2FsdGVkX1/yUkqTWL9l0202IO/jVWSkGJcO5NjtcNPlhtk/DEpDXf9vCeZIYbmzJskShCKT/87OrvhQfzSaGZWdnrHVnbBNiKlpnOHzuhc0ue5OyMqyLFaiQuH4yOteieOlKstAMP9Im3I3CCVF8k8K1Di1MRXGFnLlbZkgbNZFRjbMmgH2MvsFx5WQJf3ZA4BGVYmRj6aWcgLpOYzDmvYzOt6vzpGJ/eZNfPud8eqpzZpJVJRz4CtAAF9yFcylIrk86wscPti9/1w5iMw2erSg/nZWdy75sDBcwyf737r7RilO7dOx5NwR7VtHwRpImQbhE1fPUl1TFthXj1Q4N4e/MumdJkkXLrRHaqWy8I2tV/Fs2bkxJXgRTUmqNoCy9tqbZ0rm6uIhIJ+wtaEL5cTceINjCtR6NwVYhBvQfnOuiv90x8ZPqpqrchrY9smVKTHUAqAKO8cF5gHpH2MOEuJpr6wlgeu65ijhbA7SWBwqYTE2EmcVCfbUsIjMzOIYIeC4ko5/lh0pllFd81thqcStoBXsREotdjTeUvmY6lGQuLQHJYHeYesrj85OB0Yh4ZOpMYHlrY8V/2LsfrWQRdsc37CJOpHgS0FqNmSA+yAnBvBK6F6lUs1f+NEG5eqF3ECAuaJcDFro8HdlFhuwXRj73YR7YiXN7M3Hwb/25Zh5qdNp6T7MO44rVug3CN4oN1xdbrib7bXUBpiLmWKoq5hYCrfw/68GqMQj+yoWObD1KKisUyOKxanJUlcF0XR+Ou8qs1amBM6tiJDBggB7zIlc3/TbZeRI4qfI7WEWwb4MKeYG/w+0btaY1oyGsTuoyxeTfM2MNDdQpsQ6p+sS/si0OanhRqfS0G7kxuZcAcvjGXQrWcIxYD6NzBu74OL/hxW8NZjwxrXut+QmqTRodrekY5SlTN4Yl0AWuqICp034+L9KRLoPmU6+6h+43RDvB6jIYs9wNoFFJQUCYgT
 SytqMVJp
 6styur628z/70qfWNJb8P62FUUMsfGPVzHmovsLL82xTAEXPt0aqNcU5+RA/wgzqQWQsTYQJU+Nb8zVifP6hUABuC1EB+iAmdx/l9/hksC0EDU5/vt/29qQ6gTSe2PEaQgr7zLLWzJ6ic6qjruiCbtIkXm8ZSekSoJbPu5fQ01z2WZiuZL8i+1GaeiXyiH6vsjrHRbA0ZqFjJTI1YsxbnoQH6vT1O1XWu8JyICAQWOf7KJ3Is6qA6zwKGVjUX8MvH6xPJbnnXOvweIFdy67BdotxqBPP5cE+niQRmqnp1vLf0F3rjYKdyjDPU9LPWeJhYfd0bkQbnMAyEKS5nDMV9JaKh96XogxQLsGKQily2XiSaf8LDfMcK5YpHCpnqAI5kcaTVLcvQQos1IOjik1/JHr3q0/4qSDYU/iiqzHUtudGWuZHTsG/FPQG90MhHSPS/RyEvSNSSzP7F7oMlXQzzPFHRRaWJM/kDi9rvGd8wczwOymDPj1vg00ZGSNPmG0X4Xzg52OS3bjQjEt3nSjBtdMPniqY5BUwtBTRUy++XvmHc/iyU4PhS5E692B8mdF9n6qjzYXeceErZChHga1VkeVAqSKGQOjhiKzHg0UVXmCkEhryW9lqQ1vUHZqgAF3bzH0+vPTchDgQx4wAsV7fV5muAzZN9kR9ZW7Z6gXK88mquUd8co4iOwyAVpE1wlopoxybjIiCFFD1f+TI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
> Do both of these interfaces allow for passing in a read-only file?

Yes. udmabuf checks the seals of the memfd but not its access mode, and
exports the dma-buf O_RDWR. With an fd opened O_RDONLY, for example
through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
mmap() of the dma-buf stores into the file. iommufd accepts an O_RDONLY
fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
can then write to the file.

> I don't quite like the WRITE indication, because it gives users the
> opportunity to mess up :)

> Ideally we'd just not support read-only pinning ...

The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
Jason is fine with requiring a writable file for every
IOMMU_IOAS_MAP_FILE, the flag can go away.

> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
> spelling that out.

It does not call memfd_pin_folios(). It takes its own references to hand
the contents to the next kernel, and nothing writes to the file through
them. v2 says so in the commit message.

> s/will/may/ ?

Done.

> But also, why do we have to specify that only this flag is for
> memfd_pin_folios?

The comment meant that the flag goes to memfd_pin_folios() and not into
gup_flags. The type says that now, so in v2 the comment only says what
the flag means.

> We should probably have a dedicated __bitwise type for that. See
> fop_flags_t as an example.

Done: memfd_pin_flags_t.

> This function is getting ever longer and uglier :(
>
> Any chance we can move that into a helper?

v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
two checks and raises i_mmap_writable, and the wrapper lowers it after
the pins are taken. The kernel-doc moves down to the wrapper.

Thanks for the review. v2 follows.

Ding Feng

