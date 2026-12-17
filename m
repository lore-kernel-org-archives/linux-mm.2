Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CFE3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PaL+133h
Received: by kanga.kvack.org (Postfix)
	id B49336B00EF; Thu, 17 Dec 2026 11:49:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFA326B05B1; Thu, 17 Dec 2026 11:49:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0F786B05B2; Thu, 17 Dec 2026 11:49:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 875386B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:49:01 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6B98F120360
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:49:00 +0000 (UTC)
X-FDA: 85554059640.28.D33FE87
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf19.hostedemail.com (Postfix) with ESMTP id C97091A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:48:58 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PaL+133h;
	spf=pass (imf19.hostedemail.com: domain of 3eRIkawYKCI4AC9w5ty66y3w.u64305CF-442Dsu2.69y@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3eRIkawYKCI4AC9w5ty66y3w.u64305CF-442Dsu2.69y@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526138;
	b=CLJUg/EibEZtsT/VwbaQ9Ph+uvdcOSYpQBtQd4rdzfuZjwNpaiWQwgp6faz29MihIQJ5PT
	mwZgCNbgkdhY88W9bCZRL4E3+hBIennyP4730Rd3LkRP50VKu3zi7o4B8ZDVUi52wn8PbU
	ENtW8E69bzm0Ncd/CFQVuUVn+FFZcn0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
	b=jwWP+4H084tYQEx8pbKhHTDQqEHfJACZT4Z5xbFoCmBQjhTmDKj4b5n2CTon8Y4V/bTaZc
	zACJ6B1eEQpKJpHsh/KXJEUUURtnIF9Ze+LgUIVVVNPk2G8L/mOeiwqvWAvuhdTs7+5RWt
	OkL5c8I4KIGK+Iwxnc7ZH/o1f/KtKms=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PaL+133h;
	spf=pass (imf19.hostedemail.com: domain of 3eRIkawYKCI4AC9w5ty66y3w.u64305CF-442Dsu2.69y@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3eRIkawYKCI4AC9w5ty66y3w.u64305CF-442Dsu2.69y@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so800474c88.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526137; x=1798130937; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
        b=PaL+133hiQyjTjT3THnCFsVGBEL0y3sMrxxy18llY2m35Jaz1YQlNc5yLFcpkxm3j6
         sI8xXzukRtTJQrJpK8xwD7n6gLgb73nBWR4L5lCFm9LJ14Df3rIQcbtDyhPzkakw8TdT
         VBzEIddQQxy5wBqEThmQnjtCx1J5rVkj2KM0U/LMaU18pqTE/d9BGpkVMzkOsmM72ocA
         KblejDWxJRNdAcBWj23NNDO7yrSmQh2252z/NXKzcuwd2l3U0n06cFKAdkL4UZ0SNQ/X
         1qRxKGYUTkkzxCKSIAfEsEwkuuN+8SOiEMhbJhiTxdzSs4iz1QQ3i7awDYNXeVFbjHdj
         mM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526137; x=1798130937;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9WzmVPSL0P4wa9uP07RVaoTwvvuaegirnlvalOGrDQ=;
        b=VQJRHPgR+AjCxrjOWqrMn5ucL08HNU8aXBW56H26Kvrmgfw8hSAEkaGSQdk2JssYU9
         Oy5AiGdKInjedt9Hm9Ju4jLwVWzg2C1xXss9PaMn2yJ+awG3pi97owUC1o7HNCJ1iv8e
         YKM2phMRsd4odu6/XtzH1HUwNjcIhZZmfM9vw9i6yLn+4u0SPbdzu32/RGkpXCFIfJui
         QEWTP+nhEBx6PW49VRAtHx0LjdWtmx1yNU1+1Dfu0gXJ+LD3JOm/QLVlv/W7izNRQ1wq
         UQ6O/x680995rAUkkiRujcBLZVk3of5yV131xF3DGzCBCDzvzBEa2D3RUps6iuuXhy3L
         Rx0Q==
X-Forwarded-Encrypted: i=1; AL+hErGoEYr2fJXZfdeDXKqv8W+OhIc+Z11mRNbo41ziW80R6Z2CtlY+RLXGvc+Psl7HeAxNqTTEIyn5uw==@kvack.org
X-Gm-Message-State: AB4q+uHF9duZGc+8fUwCqNFCfGuy6ixyeIBkXgir8nhMi2nQLHS3Yy9g
	Dcxor5xZJO9vcnJ4p/zQog1k9P+sZ39s8wdjdyKsKHy4bLjD+RRqmecQNDDUDVqhIGPu/j/bAox
	6z+XCLg==
X-Received: from dlgz27-n1.prod.google.com ([2002:a05:7023:d21b:10b0:1bb:22a9:4f3e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c7:20b0:1bb:8e57:ef1c
 with SMTP id a92af1059eb24-1bc09e48d02mr2064193c88.28.1797526137029; Thu, 17
 Dec 2026 08:48:57 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:51 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-1-surenb@google.com>
Subject: [PATCH 0/2] mm/percpu: avoid unnecessary obj_exts allocations
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C97091A0014
X-Rspam-User:
X-Stat-Signature: qhne9bqaetcqwqzt3wewqpkmi5oncd1c
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797526138-79380
X-HE-Meta: U2FsdGVkX182px0rUcJIcjwGodb9X20+1spiFc+II7UmQ83TPDg3T3c3THC796rvwUMurNpb9gAS0u1Fkbvj5HWPrDDjAoj3tmYMU8O5dYNDEYPWDPagw5+Z7ge39mEkeVxXXpDbaXuyqWYecBKAhGDLzCBDfQJL0EldOSlj9E0CDT4U/76/Bd8ewHUhn5DaTbvUH/QdBQGzvbXgaAG9MTstp2AfQqTUQH5vuTPr7Tse+RTSO4sCcumoZzqayWx9S8WHIzTJYW3uz1tP2iCgH0s+tOPxkSBCzpauzhxRQXOl+DBTym8RQfKln1nZcvq3IGNYiXTLe8AG4Xgoe9vHC1HMtlMjOr991syo/vNBQ/6OuBMMc0L21x1M3Q5xRHRA0R48CN0fDcR6LPicizyqkKknRw1gscV8MiGddr28yv/a7RFKF7FQkiGKaZd0qWSDpioRhXU5NdQ8uKRsgwmbTUJNZZdbYKi46u0SceQu/tzVvmY81TrZ40JoNdshGZUk0E0jnb/EVNFazxnXaEk8Fz0cSIER2+PFK9s2/sgvWoaJGB2P80BKwfR6bMxc4jfk1ycMb7fYfPUaDvpfrRAkr6ukqXevYfyW7YKiBwWRSYdFlS+c2oiz4UJVQRHzx1vOQ58SYLdLXFCULhH9s/oQUj5QURMVlsYqnkTN6iog3c2yBM2u+x7zyPapjD997ZFcwibk6OcLgvSjkeLdrhlOJEw+QIIhTorayvYcyEnyrmRNs0u0wj/b5YGjFmwISm38c0U1e9E+q2Cr6zGcD1m493NZrSU7YUZhkRHzfS5WZ3MlRyEVE81XXNZqsrO1ASYdsw6FQVshh1JpSgyF98t4KW3In0k+DaESsUpU3YnCBfVxvwUBI8IrVcG/bH51c+O9ogGks2My1THPRlS99EFrOosbYru6wpOmOcyN+8sLj1qFM2G6acTpp3O5jkuJRVm8Pt1lryZ1gArfLH+EhOL
 JpfDzGeK
 jytvGzc4R7JH5eiQZp63BEoOZUSvfPSJKh4B9X/4iA+fyMH9bIM6Qg8qHCJTvFOjy04cKsVwrcfZBvz2WWvs/UDqfnk6i7lKC0xP3pB21id3jPooUQtKZktb8Z752M3fF7JDrzveL99x9G/jKWjU1aGLBgPCclr4OnOBmogUPNv1Zgakzt1lFzSatEe7s+mnxgOWK/NHZUngK6Svm6PeqLCHdoKZydamhHb9woa500MuRrWXc2j0SHl2VGfX1wcHTqfYRx5lIxCPAge65IRFTURLgVruShWKWEag7+UMnEdbSvEofIl1tDNwpHopn0XXTaJU3h9VwIFDZ7CZyPtF1Dwf++r71HDdZNbU7tG9SnXKBf4ZRbBVOUapO3qmMiyCB/p8pU221AJhT991Pjvyz2Nl/ZjBECj9Zaydd62A5AktOPizDb5eqtVoAkOq0mr9cgm53Y04g9rN9PMTR5uJAb1KmJ0jHwH80zlZGcTdDKulaQmBM0R2ZN57aRAwEFK0EggOKhrelLNGZvG2MvCBxQrvCEvC1aD4urARaqpt2cQlOierH/ADdimLE/PB5+3mRuUutlSzBIabk6lR9AHgTJHjGticOdu/r2omYni0MUpGJwJPxnJR6QBDPXSd93DrixNVVvEFiSdsTF8xOSBFQS/ztkrqGrS+CSi3PgaDBPGMz7Grjsw5wcYmcL/hIJlySc3as6+nr34q7P0LphRutcZ6r/bVOsrrI4A7Jb4TCPNOlcGrKQTTFgIw0jJpG4Hk/aqf+Y5ocaBgdgQKDLH760xATjRELSgKoojXgjk9KJhumMx3sgG8EKSkog3/GXCn2xahx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
enabled by default and not requested on the kernel command line, or shut
down due to an initialization failure), every percpu chunk still allocates
an obj_exts vector. If kmem accounting is disabled as well, this vector is
never used and its memory is wasted.

Prevent these unnecessary allocations by checking if profiling got
disabled instead of relying on the config option.

While at it, move need_pcpuobj_ext() to mm/percpu.c where it is used and
refactor NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to
remove scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup is performed
first and does not introduce any functional changes.

Suren Baghdasaryan (2):
  mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
  mm/percpu: allocate obj_exts only if memory profiling is supported

 mm/percpu-internal.h |  9 ------
 mm/percpu.c          | 69 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 52 insertions(+), 26 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


