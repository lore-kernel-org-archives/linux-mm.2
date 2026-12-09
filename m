Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87663606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pDFRZ3jk
Received: by kanga.kvack.org (Postfix)
	id 11AD46B05C4; Wed,  9 Dec 2026 13:33:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CADE6B05C6; Wed,  9 Dec 2026 13:33:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAE3F6B05C7; Wed,  9 Dec 2026 13:33:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 941156B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CA0A1404E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:15 +0000 (UTC)
X-FDA: 85525291950.05.65226AA
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1477AA001B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pDFRZ3jk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 36J4ZawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=36J4ZawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841194;
	b=fx9fGHg+bcRPyJkYLyzetNAkPLsy6Q6Ry2oE3r1erPmlZF5XObgYmhRw1+4oAruL+06sjg
	JUKViv3zFrEmCuagScov1Qd4q3pYkzhJJN2fA6a1hyQk3NDHBjmzMAaiFyBxMW+Z61mxaA
	kn1DMd/d1y4ij8o7ou2uemGLuh4r7WY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
	b=zgCHPvMvK7KuevPGPBwuS9Vd7mEr7ZCRamGK6CNVYrWhtqY22vTgbicThP0vzUZBGvLvnu
	8wnME3KdzQ3ci6j/wHaCxbgHWEml20iUxcEK/J4yhfmzxnyjiXEiUKQB1o2FW1FIqdEf3U
	8XeZAWpFEw1Jdb02ta3f8u1vgmGQ2tM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pDFRZ3jk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 36J4ZawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=36J4ZawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5727b04b81eso765284b6e.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841193; x=1797445993; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
        b=pDFRZ3jkuVMtuRh+GSfd/78ap/HoN1qssbpoqhXLD50G7cl1vZJxFio/fxaYzpjTMn
         wp3e0bxM7yE/04Wh1orZMl2C0kwlZk4fa35ocS9SdCMmWljZK8y4R69qKjhue39M1K8f
         T6R1sgtbQ0xP/wirtu0aWyk2eGUuQCtdZ/v0mTfA1PA0pLDVjLV7+CNsQqgeWDNH5Qfa
         y6vsLnhfkGYWs6wlcS4OBzXc5yYDfAuBDoJJ+eJ6oYaWSyiIxkg8K4bSaVwQlVXgeg7R
         nbA9HBJaQUk6Hnl5cBtAwhXHCj7WoMV8YNEmo/Ptozf7V+Ofb+qNEZ1KHScqWhBZaJLI
         SrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841193; x=1797445993;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
        b=iSpfCDaZhikuPQ1l+be104umj85h+kwHUtocGVq5DgDz4ZL4sX7PaQUte2UJcnlm91
         WX0/2HN+rEBz9VwBmmowXbK2wOoBHRbgSpbLnnQFg0r6imn3sYbROb0kNWgXRI96w66F
         m/oXEhQjeuS2t50ctX1Wx4Ekke4JHEWAGNgaUativYy4DRocFepxxLAnBW7+4wSOD+Nh
         ceM4dDmVMBqeJo/1EtRCZWQL4QUnCRbXsnpzGe5jP91UivlNda6ytYiCy2M1IuBF6rP4
         lvyiA/lwQ9eNM3p9oRoHT2r6pLWQO/igVn4BHVLn2Z8Pjpx2JuW4O3+7rG9vMioaZgiN
         w8qg==
X-Forwarded-Encrypted: i=1; AL+hErHl3ASKwwrEKHWG0LPaui5t+8UreCu5kAUkOuXI5uVaCtF6hrpnWYJsJ60GWjc6UAoy1HaILHhPsg==@kvack.org
X-Gm-Message-State: AB4q+uGRuwi0lBeArtbCJqIoMt5HRsw6IaDvqPQaN5s0wIoOu9fCdnM+
	TKJUdhQnhuSAIQXxwtTgLWg+mYpzkPhMKAES0yDyU03+J0hVtkx2dbG/KONowCuYXQciEZWvTl5
	wgwUbbGyEgQ==
X-Received: from jaqa20.prod.google.com ([2002:a05:6638:194:b0:624:49dc:558f])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50aa:b0:4d6:90f3:74b4
 with SMTP id 5614622812f47-57f93f63461mr3350033b6e.52.1796841192731; Wed, 09
 Dec 2026 10:33:12 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:30 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-12-bgardon@google.com>
Subject: [PATCH bpf-next v5 11/13] bpf, preload: add bpf_preload_oomd loader
 and bpffs pinning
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
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: pq5ft9szsm8oaoy3s7hpyaf14ygh6w5d
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1477AA001B
X-HE-Tag: 1796841193-123122
X-HE-Meta: U2FsdGVkX1+gvYUpm7AN6ZlzTmvXgmAGAl5dHxQaP39mPOwBevrVkzILa7yX3AqQvFbM+TVIwnC6DaEMO9k3A2BxBnx6CKRaxuFygHl3cZ0suXBHR6Tug7MgE1tWNSgcA08bokhgrAkeL6ekwLfnMO9C0TmaTj0Yy9qgZ8GChTpn151At9o5zeLkdJ9X8lJK/6XHfO7MeGyLLX5xLLWXQXGzs3dDP55dOVngjiB2wcTmYa43GSWynvsAAlU/VxwTAoo3S1WMqtsiqS22PotqBiWRtyRjsCoc1rrsoWDCdxnQi/quMMsHQoCTRQ6psw6S8j2mUbbXc0T5h5SYXycIibUyh6zEVWj7/jXXR8iZ6iey/drKtbJBVebaVq6YyLSpvV0Sb8rADhSqQ7BCozZvMgH1JMwzN2JJ9ga2kbRapvMQVMhl2GuhyG4iTVUSqpsOQR5Usyhjf5GdGMU3/41HyPLaFEaTHoaEIaSZka0o2WtJiI+j+LTD+OKRonY9vcpF1lIfnuqNr9tB74EOHHsScFi0oLisKuy50k+42yf0EqebjcVa2yaA1+LlNycQkINJDOEL0yXAJ39MjC9cTn4bEnRho+l/DzKqvUE6VxdOAs69UyJcWsfUsIBGFUff92ncKlrtliosg/+r8nrFz8BezlS+d7fUwiRCAGxZKSsLTAxtEtHrMWMNuz6V2nqXkIihUOfAPNKGJsFYODmst1o500qwCAXZAwyM+7s/31ZVu0/F//LC0h1AeGuR3KoYXFzzbmSxRngkqDydroNmRLeULGs65h3LG3BokuKFOBoQalKSdSHARs9H7y/qfbRROeyElkptNAEdOdui3jnW0anxuwGh/mV1m/FWhNPN5OCW3kZrnTlE2hIpIc0U4Db4RvTMctwQxKgHQiJtAHdJsBzMRhE2jor6w0B4tReT2h4IJ4M8POL1ooyJLxa5kkGUejguzcOdTyxZPFDjJNPhS5l
 578zXwCq
 QGuEVqwk2nJrTP0gndRbTMgwjhUsHxOPp41oOO1EXTWlAcS1wCpmJXgvDBQcSO+QvgIb48UnigrMenQcZj7UU0YaCuoejhHibHQp7NCRYz+P/O28EtraYiNphxDOnG6Wh8IO67GXs+uKr68ugyz07sAGauzWNWVR1bkM/RkYuM3HtVAFPc0ib3UWbuUsx07ZK597obvMdx1zQ4MNeHajf/9/lRfsK9diVyONwIFp8ag8waQusZNQHOx1DGOIGXKaVCK0GwFWqv4ubuhuHP8JL+LcPxUtko3RvgXopdEK0iYb6+m+66sdMDAJa1iTP4It5BCpr7P8s8yrcNZbovXH2UZqbcxxdnDGPuESg/pDP5RUl6fK+B/cXWFnNyzOecxh+P/SK7vqtggY5mZR1VaUHhnCcRVLe35jycOidHd8GMhjyVomz27GVPShqnhATADk/rNLL2+bUqFbona3E8aQUMy4YlKQ6WdEuCLy3i6lgCq7WrBqt0KoN8cXIT8pqjb5mv7BYQP9U5HZ9zNvl4w22bhaVOpVH3PvjU14XRIOTeqfqBib7dJ1pv2XSdhHkJkgDBIWWAIxyNOqx39S/WMf46vYzlmlSue9y9QHaApL4r+9w1JJukaVvmcn+mFQhczj8ikciCfTzVbLEIJNPc9EUdjY+4lj16PPXYZLgMRIk5qmlVrlTRjAGh/UD0hh9sLIBfk1Q3fWZyE2fMKLyfne9DLC8s1oL6pzP7O0if6eRXUdVM7LyI4vKFGhIXwnczFYAOjAJU7p6WcxP2k7zJwcCHrSHXLvbq5BrWMp+zT/EYtfVAhsFLqlVs8kxAyiDWxJBxV73D3HgEz6rYu6GNGAvnmIgZHSSRwPKhdQskuGZ6+v/Yt+3Q1rR/dAwCWAq0zF4gNo0tvW+UBTxE62avrqLTJ1FaafXnpbyzSrs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CONFIG_BPF_PRELOAD_OOMD (tristate, default n) under BPF_PRELOAD to
load the precompiled systemd-oomd style BPF OOM policy into vmlinux (or
as a module):

- Disabled and unloaded by default (enabled=0), imposing zero boot-time
  BPF verification or map overhead when unused.
- Lazy-loads and attaches to the root cgroup at boot via
  bpf_preload_oomd.enabled=1 or at runtime via
  /sys/module/bpf_preload_oomd/parameters/enabled.
- Registers oomd_policies and oomd_decisions for pinning into bpffs
  once loaded.
- User-loaded bpf_oom_ops policies attached to descendant cgroups or to
  root with BPF_F_PREORDER automatically run ahead of the built-in
  policy.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch adding the kernel loader (bpf_preload_oomd) and bpffs map
  pinning for the precompiled BPF OOM policy.
---
 kernel/bpf/inode.c                            |  61 ++++-
 kernel/bpf/preload/Kconfig                    |  13 +
 kernel/bpf/preload/Makefile                   |   4 +
 kernel/bpf/preload/bpf_preload.h              |  16 ++
 .../bpf_preload_reactive_systemd_oomd.c       | 244 ++++++++++++++++++
 5 files changed, 336 insertions(+), 2 deletions(-)
 create mode 100644 kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 42292b699070..84b48a5a812b 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -493,6 +493,22 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
 	return ret;
 }
 
+/* pin map into bpffs */
+static int bpf_map_pin_kernel(struct dentry *parent,
+			      const char *name, struct bpf_map *map)
+{
+	umode_t mode = S_IFREG | S_IRUSR | S_IWUSR;
+	struct dentry *dentry;
+	int ret;
+
+	dentry = simple_start_creating(parent, name);
+	if (IS_ERR(dentry))
+		return PTR_ERR(dentry);
+	ret = bpf_mkmap(dentry, mode, map);
+	simple_done_creating(dentry);
+	return ret;
+}
+
 static int bpf_obj_do_pin(int path_fd, const char __user *pathname, void *raw,
 			  enum bpf_type type)
 {
@@ -1126,6 +1142,25 @@ static int bpf_parse_param(struct fs_context *fc, struct fs_parameter *param)
 struct bpf_preload_ops *bpf_preload_ops;
 EXPORT_SYMBOL_GPL(bpf_preload_ops);
 
+static struct bpf_preload_oomd_ops *bpf_preload_oomd_ops;
+static DEFINE_MUTEX(bpf_preload_lock);
+
+void bpf_preload_oomd_register(struct bpf_preload_oomd_ops *ops)
+{
+	mutex_lock(&bpf_preload_lock);
+	bpf_preload_oomd_ops = ops;
+	mutex_unlock(&bpf_preload_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_oomd_register);
+
+void bpf_preload_oomd_unregister(void)
+{
+	mutex_lock(&bpf_preload_lock);
+	bpf_preload_oomd_ops = NULL;
+	mutex_unlock(&bpf_preload_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_oomd_unregister);
+
 static bool bpf_preload_mod_get(void)
 {
 	/* If bpf_preload.ko wasn't loaded earlier then load it now.
@@ -1154,8 +1189,6 @@ static void bpf_preload_mod_put(void)
 		module_put(bpf_preload_ops->owner);
 }
 
-static DEFINE_MUTEX(bpf_preload_lock);
-
 static int populate_bpffs(struct dentry *parent)
 {
 	struct bpf_preload_info objs[BPF_PRELOAD_LINKS] = {};
@@ -1185,6 +1218,30 @@ static int populate_bpffs(struct dentry *parent)
 out_put:
 	bpf_preload_mod_put();
 out:
+	if (parent->d_sb->s_user_ns == &init_user_ns &&
+	    bpf_preload_oomd_ops) {
+		struct module *owner = bpf_preload_oomd_ops->owner;
+
+		if (try_module_get(owner)) {
+			struct bpf_preload_map_info maps[BPF_PRELOAD_OOMD_MAPS] = {};
+			int oomd_err;
+
+			oomd_err = bpf_preload_oomd_ops->preload(maps);
+			for (i = 0; !oomd_err && i < BPF_PRELOAD_OOMD_MAPS; i++) {
+				if (!maps[i].map)
+					continue;
+				bpf_map_inc_with_uref(maps[i].map);
+				oomd_err = bpf_map_pin_kernel(parent,
+							      maps[i].map_name,
+							      maps[i].map);
+				if (oomd_err)
+					bpf_map_put_with_uref(maps[i].map);
+			}
+			module_put(owner);
+			if (!err)
+				err = oomd_err;
+		}
+	}
 	mutex_unlock(&bpf_preload_lock);
 	return err;
 }
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0bc96d6..51dec800a87f 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,17 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	tristate "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && DEBUG_INFO_BTF
+	default n
+	help
+	  This builds an embedded systemd-oomd style BPF OOM policy (using a
+	  precompiled light skeleton) that can be enabled without clang or
+	  kernel sources via bpf_preload_oomd.enabled=1 or
+	  /sys/module/bpf_preload_oomd/parameters/enabled.
+
+	  Its configuration (oomd_policies) and status (oomd_decisions) maps
+	  are pinned into bpffs when mounted.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 20f89cc0a0a6..d46dd89ab6a2 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -5,3 +5,7 @@ LIBBPF_INCLUDE = $(srctree)/tools/lib
 obj-$(CONFIG_BPF_PRELOAD_UMD) += bpf_preload.o
 CFLAGS_bpf_preload_kern.o += -I$(LIBBPF_INCLUDE)
 bpf_preload-objs += bpf_preload_kern.o
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD) += bpf_preload_oomd.o
+CFLAGS_bpf_preload_reactive_systemd_oomd.o += -I$(LIBBPF_INCLUDE)
+bpf_preload_oomd-objs += bpf_preload_reactive_systemd_oomd.o
diff --git a/kernel/bpf/preload/bpf_preload.h b/kernel/bpf/preload/bpf_preload.h
index f065c91213a0..5b154c8a628a 100644
--- a/kernel/bpf/preload/bpf_preload.h
+++ b/kernel/bpf/preload/bpf_preload.h
@@ -2,6 +2,9 @@
 #ifndef _BPF_PRELOAD_H
 #define _BPF_PRELOAD_H
 
+struct bpf_link;
+struct bpf_map;
+
 struct bpf_preload_info {
 	char link_name[16];
 	struct bpf_link *link;
@@ -13,4 +16,17 @@ struct bpf_preload_ops {
 };
 extern struct bpf_preload_ops *bpf_preload_ops;
 #define BPF_PRELOAD_LINKS 2
+
+struct bpf_preload_map_info {
+	char map_name[32];
+	struct bpf_map *map;
+};
+
+struct bpf_preload_oomd_ops {
+	int (*preload)(struct bpf_preload_map_info *);
+	struct module *owner;
+};
+void bpf_preload_oomd_register(struct bpf_preload_oomd_ops *ops);
+void bpf_preload_oomd_unregister(void);
+#define BPF_PRELOAD_OOMD_MAPS 2
 #endif
diff --git a/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c b/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
new file mode 100644
index 000000000000..ba31e8ce4cab
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
@@ -0,0 +1,244 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/bpf-cgroup.h>
+#include <linux/cgroup.h>
+#include <linux/fdtable.h>
+#include <linux/init.h>
+#include <linux/module.h>
+#include <linux/moduleparam.h>
+#include <linux/mutex.h>
+#include "bpf_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static DEFINE_MUTEX(oomd_lock);
+static bool enabled;
+static bool init_done;
+static bool exiting;
+static bool maps_registered;
+static struct bpf_map *oomd_ops_map;
+static struct bpf_map *oomd_policies_map;
+static struct bpf_map *oomd_decisions_map;
+static struct bpf_link *oomd_link;
+
+static int oomd_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_policies", sizeof(maps[0].map_name));
+	maps[0].map = oomd_policies_map;
+	strscpy(maps[1].map_name, "oomd_decisions", sizeof(maps[1].map_name));
+	maps[1].map = oomd_decisions_map;
+	return 0;
+}
+
+static struct bpf_preload_oomd_ops oomd_preload_ops = {
+	.preload = oomd_preload_maps,
+	.owner = THIS_MODULE,
+};
+
+static int oomd_attach_locked(void)
+{
+	struct bpf_link *link;
+
+	if (oomd_link)
+		return 0;
+
+	link = cgroup_bpf_struct_ops_attach_cgroup(oomd_ops_map,
+						   &cgrp_dfl_root.cgrp, 0);
+	if (IS_ERR(link))
+		return PTR_ERR(link);
+
+	oomd_link = link;
+	return 0;
+}
+
+static void oomd_detach_locked(void)
+{
+	if (!oomd_link)
+		return;
+
+	bpf_link_put(oomd_link);
+	oomd_link = NULL;
+}
+
+static void close_and_clear_fd(int *fd)
+{
+	if (*fd >= 0) {
+		close_fd(*fd);
+		*fd = 0;
+	}
+}
+
+static void free_maps(void)
+{
+	if (oomd_ops_map) {
+		bpf_map_put(oomd_ops_map);
+		oomd_ops_map = NULL;
+	}
+	if (oomd_policies_map) {
+		bpf_map_put(oomd_policies_map);
+		oomd_policies_map = NULL;
+	}
+	if (oomd_decisions_map) {
+		bpf_map_put(oomd_decisions_map);
+		oomd_decisions_map = NULL;
+	}
+}
+
+static int load_oomd_skel(void)
+{
+	struct oomd_bpf *skel;
+	struct bpf_map *map;
+	int err;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel)
+		return -EINVAL;
+
+	map = bpf_map_get(skel->maps.bpf_oomd_ops.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_ops_map = map;
+
+	map = bpf_map_get(skel->maps.oomd_policies.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_policies_map = map;
+
+	map = bpf_map_get(skel->maps.oomd_decisions.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_decisions_map = map;
+	err = 0;
+
+out_close:
+	/*
+	 * Close all temporary fds including fd 0 so the caller (init or
+	 * userspace) does not keep BPF fds open.
+	 */
+	close_and_clear_fd(&skel->progs.oomd_out_of_memory.prog_fd);
+	close_and_clear_fd(&skel->maps.oomd_policies.map_fd);
+	close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
+	close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
+	close_and_clear_fd(&skel->maps.rodata_str1_1.map_fd);
+	close_and_clear_fd(&skel->maps.bpf_oomd_ops.map_fd);
+	oomd_bpf__destroy(skel);
+
+	if (err)
+		free_maps();
+	return err;
+}
+
+static int oomd_enable_locked(void)
+{
+	bool just_loaded = false;
+	int err;
+
+	if (!oomd_ops_map) {
+		err = load_oomd_skel();
+		if (err) {
+			pr_warn("failed to load built-in BPF OOM policy: %d\n", err);
+			return err;
+		}
+		just_loaded = true;
+	}
+
+	err = oomd_attach_locked();
+	if (err) {
+		pr_warn("failed to attach built-in BPF OOM policy: %d\n", err);
+		if (just_loaded)
+			free_maps();
+		return err;
+	}
+
+	if (!maps_registered) {
+		bpf_preload_oomd_register(&oomd_preload_ops);
+		maps_registered = true;
+	}
+
+	return 0;
+}
+
+static int oomd_enabled_set(const char *val, const struct kernel_param *kp)
+{
+	bool new_val;
+	int err = 0;
+
+	err = kstrtobool(val, &new_val);
+	if (err)
+		return err;
+
+	mutex_lock(&oomd_lock);
+	if (exiting) {
+		mutex_unlock(&oomd_lock);
+		return -ENODEV;
+	}
+	if (!init_done) {
+		/* Early boot parameter before late_initcall_sync() */
+		enabled = new_val;
+		mutex_unlock(&oomd_lock);
+		return 0;
+	}
+
+	if (new_val)
+		err = oomd_enable_locked();
+	else
+		oomd_detach_locked();
+
+	if (!err)
+		enabled = new_val;
+	mutex_unlock(&oomd_lock);
+	return err;
+}
+
+static const struct kernel_param_ops oomd_enabled_param_ops = {
+	.set = oomd_enabled_set,
+	.get = param_get_bool,
+};
+
+module_param_cb(enabled, &oomd_enabled_param_ops, &enabled, 0644);
+MODULE_PARM_DESC(enabled, "Load and attach built-in systemd-oomd style BPF OOM policy to root cgroup (default: 0)");
+
+static int __init bpf_preload_oomd_init(void)
+{
+	int err = 0;
+
+	mutex_lock(&oomd_lock);
+	if (enabled) {
+		err = oomd_enable_locked();
+		if (err)
+			enabled = false;
+	}
+	if (!err)
+		init_done = true;
+	mutex_unlock(&oomd_lock);
+	return err;
+}
+
+static void __exit bpf_preload_oomd_fini(void)
+{
+	mutex_lock(&oomd_lock);
+	exiting = true;
+	if (maps_registered) {
+		bpf_preload_oomd_unregister();
+		maps_registered = false;
+	}
+	oomd_detach_locked();
+	free_maps();
+	mutex_unlock(&oomd_lock);
+}
+
+late_initcall_sync(bpf_preload_oomd_init);
+module_exit(bpf_preload_oomd_fini);
+MODULE_IMPORT_NS("BPF_INTERNAL");
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Built-in systemd-oomd style BPF OOM policy");
-- 
2.56.1.987.g2ec0ab4260-goog


