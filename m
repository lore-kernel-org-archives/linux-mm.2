Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECC0D606A688
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jc8XL9jz
Received: by kanga.kvack.org (Postfix)
	id EFC456B05B8; Wed,  9 Dec 2026 13:33:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E86D46B05B9; Wed,  9 Dec 2026 13:33:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D756D6B05BA; Wed,  9 Dec 2026 13:33:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A33226B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D794E1204A7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:04 +0000 (UTC)
X-FDA: 85525291488.09.2AD5557
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id 180604000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jc8XL9jz;
	spf=pass (imf04.hostedemail.com: domain of 33Z4ZawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=33Z4ZawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841183;
	b=g78ag4l8zFpLg3hFR0AU4KS1YLE+mU+lSuGsdYSbqD4w2Dbw1DYQ4WxYhaSVtVXA6i2yO1
	1DWmUkRC4IhnxjBW/Hxg0ukfy6yTjlUIaxYTUIjqoEVuwKF2skygbIOrvv+cGvnbvttcez
	U4AZVswc3vGwoYINUvHCwD8UOA5wXq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
	b=moc9rmRNyiPPJahgdrJjiUe0nV38SsrdbY5LWhNqMAZcVuFDe4gCq55v7xtFd+DBFio1RE
	rWNp9uP0MChv4+Eg6N1JXbCGLCGQmeCjAId2UOp8UBYowr24NoHH2FPbn7+9O9/mzf45q6
	T00ZqXZfkEbnMVXp3wFjDO8vUSSCYjM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jc8XL9jz;
	spf=pass (imf04.hostedemail.com: domain of 33Z4ZawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=33Z4ZawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8615cc92488so1216303a34.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841182; x=1797445982; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=Jc8XL9jzdQ9IziMY3mbjf289mHd6+5e7N/8551ReVR2uqcDYTNKHmsjG+FQYhV04tg
         MsgG+8J+cj8rhmsrNQy1SkUssguU0upPoVQw0Nak6SFPOqTvFXwYsDiT7nWge2gvQwRZ
         cJIl/uY2ExXk/7xikcnCZL/bPetnC2RjiFC7wXjwfLUn4Mh3jnTQQ5zBMhoJgP8L+CAw
         lrEszjYNp8sE2uA35wDRqPBKY4jle0KiM8MjEMbRCFFtd9oMNjP5WCmKE0Se2vfi5rD3
         UPs1gA/3aH5Xv+XIJqnawEUjcfA1Nfi4u5p0h9yuf0XaxpiiFmhpM5FpFUX17w/A496X
         FiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841182; x=1797445982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=nCkCVne68c1aY9g+2DFDVPi3iRogt3adcGxUG9qubNqnIiQVwMmXfC4N/PM3WalpBj
         IyDNH3xenvsPBj+ur0Z7AFcLvLQLwA9qY1dVWLW8VQWGxFUBaKEChfnUgXqiuOjkKEkT
         k6wyFmEaKI2ERs30VQM/SpKxw+C46Xr+sl6Y6PAj5rGumOMNfPk8sPv3jtiZGH7Wfhhb
         KTJ5Dd7Fz8EMBNoNsV4eXv2IKkFAIy1mYFM6BqfhUHLkEyig/F2lK2+zAoqoQQ2clroA
         bzssoPjWhyrD9gIU89Fe6YR3Z8VQOr+5nOd5ets4iJFqRWZ6o7lMCW4rDFXP+6CfDc5V
         N9Uw==
X-Forwarded-Encrypted: i=1; AL+hErGiA7qoFR6iDIRxiociUHoSrbowLqQmK20NB4preEhmrnH+3mscGf0iz3t5i3UyReSoJCZaJsRqBA==@kvack.org
X-Gm-Message-State: APuU4Z+mRSm2VqoT0RtH8oYMN5rpIHoY76yoZKBst/rQFSSiD5vRTzzq
	/TqJ0A52IVwM68ZcETcLgTthmVPKp9HXmK37swhwxWeyUhhdG4pRi9kdjtQtuDD3ywiuRqBzBVe
	ld+9CNwPXcQ==
X-Received: from ilbep2-n2.prod.google.com ([2002:a05:6e02:2a02:20b0:524:772:9afe])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1819:b0:57e:c959:7910
 with SMTP id 5614622812f47-57f93d61343mr2874508b6e.13.1796841181730; Wed, 09
 Dec 2026 10:33:01 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:21 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-3-bgardon@google.com>
Subject: [PATCH bpf-next v5 02/13] bpf: fix -Wunused-value warning in
 register_bpf_struct_ops() stub
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>, 
	kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 180604000F
X-Rspam-User:
X-Stat-Signature: cafiett3ysiqdz34rd1nf9xaazrmyuia
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796841182-515728
X-HE-Meta: U2FsdGVkX19ONSlBHfDHIzX0f8UXPAYmus7nxk3giLFCTMvbfVkyoJZmFYVlc2P3iZ/SjczrdimJd7X4ZAsw2wtuljnh/dTzVELs6rZfza6AJqwcONm6C1WIZOnLi9Sa8LSvuJxF27Lvz9DmWj180o04fKi8rVtNygVr4Wi32YR0EaTSq3kWztC/sJYxQc/LFNova1I3XcIFRuekN8WzETfOIVVbRJ0jozhYLcGhHj4OWK7G8l+xdp+5j6w/ptJEqkYQ6ZFbtGsnn5adqQdkfDPtPHhVl7mbsFka8M9xXqM+D9YlcsvK3hxtTY++GDaYqyq4QuITV+yt5pYCLHxZMTG8EHnRTOknuIU9s8Nr973OEoniG2e8ngyOaCjH3+Puq/c5mRHc8L+15Jj7McEnShs8XqVjStAia2np7TeGVceJJbJyBUDrX3oa7xLHX3zDfb3HGh1YsqCFWUbUAXDkjNQxTOw5P9Qzvg48E6o5WztHxDEnYPjbtA1UkigQU2A0Pv+C3xrDRS69dkvczekI2w2YBFOWTagDAsRmshp3UpVUx9M19kWNUYtx0lHlTDlSc88BwsqaNCRaSaVPkPvDTB0GTBonYgT/TScp5aWFpU1LEOtKI7gUOiu8JdJ7ZRg9D79AnKemmkjkTEEPEMqVBH0kpk4KL0otfW9pump53nvfmlX/SHxsaqw169QszTacS/OW4Gw0YCLrWDktVKcP8vJm//FcSFuLrfCCuI2mIB+LwYZQ0BWHAApZrPLfW+UZ+TkYpmzmlXAC1Pqa4ztur6EqaRRk+hqWHdfHtqmu03MBYmJNfuzPgUJsLg6cZiepw1BhEihCOeDNUnwoIdI5M6RZlTKnB4gzAuLsflpnVs/tc2vwce/TH/NAl6476VoCaBkCyzu2EOSjwHmyaIvNDHH67mIfpOO8h203QhtY5gdVikd4kVEa9nNhCPAa21JVFyR9ZAJqpifeuXP69qQ
 7HRrOJU4
 n2ST+2tiTnbaAVeUFy6sJye96RUBi5jP9s/Nk7GX1+Yh7GIEnyEt5kF7bcnMG5BVDU0QPFBZMdcKZt1QgoDi9ZVZdAMJxZZELQxDJK1hB4b56FzvWZwF/wrxporS0ze42oBDbg+LnqUS20M/NukSQeIPMxA5wSMT0VH3kcOP9gyYgPJRz4YWsmGuPNh1TebB3ulNd29WstJKARzAGYBdjPQD65g4ZnzMWpZohlZRiXdaz3OmkhWMEpQl2X5CUD2Ei9vQiYVEcC8azbB9MWQeNfmXdKJIXVI+G5qNWBMZx20+MD6Zg8lizYg72dSEzcQXm92sSi0HA6SLqxHZkv4FKXnuIg1EbHz5eFCnCw8sq/4ZJRI9lxMiBe5lZ531PnbOBh77SkqMMYU/SItt7Noa1PSda9DBbOzuhdQNTgS5AX+tXD5dy+xwkxNrzDrycTd3zwIwUl+gzmwVmgAq8qZeggNgaaYlgSD6GmwCJxxVdt2OfjdIrn3gh8axkVOo9OXJVxF0dPqsURPoeEwJbBIoMp6786t9VQ7qhdHTgvmKWxWJOtl0DT1fDBibVxS7tTRuSBumB6I7X7/ZS3SieGgCE8Zulb2C/jQq93Sc+EZ4iijEfSC7vCxClQOZcA0vT6o0OBx86+AUamMUrKkPZ4vxvoIYVyfcvMCnNDj8imszbhLoUa9xEO6YAGAwNEqRL02RfixDHBnCNpzLV3wg3z8r/d/uP0UXlUJzY/ks725J0xC7WLR5vt9RMcYrNzbU42boWc5lJXpKQux9gz6knrQNhIt7M70JHQA4PAmQGfk60MrA7tUJt6dUgFwoXKm3ZMklYJuKYlrdV1UjUlc9co+3qn3nyQIjUqTRjmz+DomnJk3b+Vyyy5Vxg3mLBL5Wnf2QkF0rjUCAz+QGw22PMPnUOAiNaqtMfltNUdeHv8sjdzRRS4FcoU3NguWDJvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_BPF_JIT is disabled, the register_bpf_struct_ops() stub
macro casts st_ops to (void *) instead of (void), causing GCC to emit
-Wunused-value ("statement with no effect") under W=1 when a built-in
caller invokes register_bpf_struct_ops() on a !CONFIG_BPF_JIT config
(such as nios2-allmodconfig).

Cast to (void) to silence the warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New prep patch fixing W=1 -Wunused-value warning on !CONFIG_BPF_JIT
  configs such as nios2-allmodconfig (kernel test robot).
---
 include/linux/bpf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 96e249bd00fb..b0efd2d4b3ea 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2493,7 +2493,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
-- 
2.56.1.987.g2ec0ab4260-goog


