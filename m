Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 509C3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hW2snuN9
Received: by kanga.kvack.org (Postfix)
	id DF2876B0612; Thu, 17 Dec 2026 18:32:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9C756B0615; Thu, 17 Dec 2026 18:32:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C64156B0616; Thu, 17 Dec 2026 18:32:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 832E46B0612
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E6CF21C3CBB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:47 +0000 (UTC)
X-FDA: 85555077174.13.7E432CD
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2CC3A4000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:46 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hW2snuN9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3HHEkawcKCO8SXRiUfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--bgardon.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3HHEkawcKCO8SXRiUfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550366;
	b=W68gWIsm0zFcZhj21iBWxwg9iPIKHXeHYMOeEOImn8bO59En5lGRkvpJX3gKrmTYTm2R/k
	ThpGDNKHLdvh+8CYSpl12BWawxvFh1fXoGM3nuUSXWW5+oBLw0UBaLklBCRaEHwGPkb4LC
	3Sl5f4BswMPWjlORBAXQtHLOc6PS40E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
	b=3idio4ZGD+3l71M1Hhrtywg4Ypc2qvZ88P+14B6Hd+uXyIcA4NfC2PrFGzgQzzZDPMMEvU
	mGyLrgsmUmUeIyiPVA67j2OuLiI+D5ZAaosBWCcEvGGVbZDp/mkgeLDFLZWhd409DfqIi+
	Qva+oOQBdVohLqPbuZroB+1obVkiP+M=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hW2snuN9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3HHEkawcKCO8SXRiUfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--bgardon.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3HHEkawcKCO8SXRiUfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--bgardon.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-721c2283991so1137091eaf.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550365; x=1798155165; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
        b=hW2snuN9xfc06+O5BMUvvvROvybhRAaQ1Y0Z7ieSPSnxP71xgXyuAO32uZts6pwkok
         j/0d0FobIuli5drjmWGIJRAA27UPzOS0aRGo9BlvpkgUB1sVqKQX64vnGlwbrrJ4kF1h
         Gc7wIhztM/OUob1NW16DkWQ+1PLxTc8HMXqLHOeQfSndDi55xM2SSV1/A1fQVvPBnnLw
         CeuHtqLvtJ193NWju2noZl7zNnRD0+2n25a56iO/hrvt7in9OpY56UQW+dCJ62SqMXvS
         onAwmF6KA0L/249s1hV0ZnbnkuLjuiHcyX2YLXxZ+snpBkFp+j1m1epeM25VGw/l+1vD
         hpxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550365; x=1798155165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
        b=dKZ6+hWRQM9avcD84PW0VqL2aADSRXV5faxqlKL/Wj4qeg4FH0JDkRYeD4rX8eJ6bk
         SfjE+wT/N4Hhe92myNa+ZKsDN73XqQoi5k3hHhPQsYP/b4tx5+u2n76ezVjLtta3fJF5
         mzHblB7R+dZau627u8GOYoPXFV/Wn4rnP5qV3m4l6r9HB4oz61rVlaS/TFLpu+b/iuu3
         EniShELP+IL7cLegLqaPsqgMfanOLzA3BYloIhxsZanMeFruJ8NErcS8pB+f+3HgFXhP
         DvBF3jl2pcFCWWCSKeA8DvauNZFg3IFUcq1uoeHAo/Wg6HNDGx3QmE6bIE1C854W/Fdh
         xqvw==
X-Forwarded-Encrypted: i=1; AL+hErFnQSN9ktcd6D8MmYJ/a7ZA8fy2ae/F6MgZD4JIEB69YPQ+7v/bn/Sktg3rqx7CbVtRLRVG5SL+Vg==@kvack.org
X-Gm-Message-State: AB4q+uFfsYQGQ8sAU7SZA1AaAFaU2qILYlPUjJkAR2jDl4dn6HANyQ3N
	jEgx1BzD5JH2iFA+E2joUEGQfso1Y2+iMMvOAuhiMhxg2BZJqz8sj3R7g+CH2eI1/f5FCu3jD/W
	zPkd6bCHhfQ==
X-Received: from iocou11-n2.prod.google.com ([2002:a05:6602:c30b:20b0:9ea:5700:bc42])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:612:b0:71c:2189:a83
 with SMTP id 006d021491bc7-725d7e5800cmr2558452eaf.31.1797550364882; Thu, 17
 Dec 2026 15:32:44 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:48 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 19/36] bpf, preload: add generic bpffs map-preload
 registration API
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gxrb8paas6nnj8w1hycfiqyxehd1wc6k
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2CC3A4000E
X-HE-Tag: 1797550366-814234
X-HE-Meta: U2FsdGVkX19fLpJ7YXUUsbonpFQVOFoIH+nUWNZwH2BJs+uYEUnUw+EDV2dafc9gOsnwVz4QxvsoNfwOJTszGRtcCctaQyJ6cpVt4ePForRvEYlGLU+3Ks8CEpyjHyj770GqWVhAaQv40DMjNhxXD0Rp/tLvjhWNCPMoAtGerNjWauZNKIFrKaOl12NkymVxUTPO7oQyFktpNexoUbb2mnG2hqYQddI68kAvTOaz9i0jCdfNj9rmJMbgrA02Wr1lu9hACtUUMwf7pPlmUZWFUZPg7IyrzJn2lkUUgvHcjUBTlb8+QXershC0R2qPqw85av3WHBdEsKKNvjkh/KqQ1Ife/GBq814HD32uGm52h3SZbeNWQ4nzTSvLTALP89K563lEYUTliUg3mGW53fBIYVdkRFb+GDttiT0aU1y4zVZkltHMvO7egWOTfSGuUSzS2Vy9e9QKyBX/sYKf4eqJHWpunQN+cm9cBLbl1yhimiBQiNXhZaqdxWWxp7C5uJTL46czJlJZ28j/k9W4xJdzWv34FvDYSExH/XJu1ZbN1R2tZ8UPI4S6ovE6M2Lg+ZIv4jPxbCYBnWiJIHV/JNpedhcAdnYj4cr+RnxkQk6HHkKrdmuxr8AucQV1p3tlGL0cS/3dKAJX3x9novhOpwOsRkyq2xiQWOn+tKayCEVjjsj33PZojsOFbSgF1qKC89ScOFB+rS+3tgyPXXWJ3BRPndJ8EN/0pb66mly6+RELynuHw/rV5KH3UwHQ6E6CrNnDtTeRFQBPK3la9QsVsl8sUVC//ve/fJq28XvGRQKk7SoUgW2BqpjdhRuKrE/dA4rDMkmd6O98hXrA/ecNKxw3clg/F7iGZkIyRvHDOe+zcAh0JN8fOuszU48+j6r8RZ4XrSU87j0AFqv+eD5aMd1v10Sg/QFg5BxLBQGlXAGjbfw1xTb/jqHL0PO/fuUOkGS1tDTWUo9zNt0XMNvuVTi
 FPiaCe4L
 C28SYgSePUBDNKeHlKQ6JHVoOYwe0BFxtWsRthVLMyum2MnITUFqv1eE7tYgfP3ha0WcFyi/IbgRIx1m6F25iTL+5y+XwWaNjIMu0BA3U1SOdhOxXiAoDKSJQWgi6gJeuhnbR4/HRhHWPw2gd3sL7PdxXu+oSwyHZKrVLwUVUQI2ZPnaa2UDsxZHkqcn95fXVuMUZBtA6ZaQZKJtR1C/tKU0l3VfqSv/SoMN+ckgv9fpjABWRBQK4Pebi2EOsnKKEKEpIa2wEySw9p0FLqx8s/WPJ6mtn0PGyomKatXN0Y9E3VHAq5XvlVxyyj57/973vGL5OCOgzqHvKdcJ8xY5VBAxr7dq6CL9C1zRYPgOEaolHhpkHUPqb+CKXP9qDtCFRAe0DB4KdTVSBDTtB20vt7I5WmHdC7kARpUTZMOHiZ/nqFxkkNDquZHB4Xj5zhwe9mThTMigBMNLsxA+ULoK00yjBGse/h9mIOE1ZN4QO3IN27QKVRUHdCHkb/NYxN28qGheUFXe9jX57sX9GAnNR6EVy46XwaI+XJVCIo5Oy6OCt7CM6BlN7oA7yVqn5hXPp6nkWb+I3kvWSSMe7Cy+0F/Zjmkwtidg/K3DFBFAaxpY4WPrSobwRoD5frwR1ufD4Gj8l+a8rkY6BxsfvS3dw2Dw/LbDBuBxNewxZ8B8LAguj0LSyMAUD2KX8PE04fjyZTBKNTGvAWcmr4fl757KneUxrgdwmm59WU3MJYzYKJpBK84QAOi90UJVhpDLe4WqlyjRNu1zjsCxOh8+H+0r9KfePRkdYTzHk5Y+5t29y83DqqXRUtPyc/9qLYKyK320gnyyt01j5B6nrRgLIvOk4YqEko4uhwLkJ4Pva
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a generic list-based registration API so preloaded BPF policies can
pin configuration and observability maps into init_user_ns bpffs when
mounted.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding a generic list-based registration API so preloaded
  BPF policies can pin maps into init_user_ns bpffs.
---
 kernel/bpf/inode.c               | 91 +++++++++++++++++++++++++++++++-
 kernel/bpf/preload/bpf_preload.h | 34 ++++++++++++
 2 files changed, 123 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 42292b699070..90e282951a00 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -493,6 +493,21 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
 	return ret;
 }
 
+static int bpf_pin_map_in_bpffs(struct dentry *parent,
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
@@ -1126,6 +1141,42 @@ static int bpf_parse_param(struct fs_context *fc, struct fs_parameter *param)
 struct bpf_preload_ops *bpf_preload_ops;
 EXPORT_SYMBOL_GPL(bpf_preload_ops);
 
+static LIST_HEAD(bpf_preload_map_providers);
+static DEFINE_MUTEX(bpf_preload_lock);
+static DEFINE_MUTEX(bpf_preload_maps_lock);
+
+/**
+ * bpf_preload_maps_register - Register a provider of preloaded bpffs maps
+ * @ops: provider descriptor; must stay alive until unregistered
+ *
+ * Registers @ops so subsequent init_user_ns bpffs mounts pin the maps returned
+ * by @ops->preload(). May sleep; must not be called from @ops->preload().
+ */
+void bpf_preload_maps_register(struct bpf_preload_map_ops *ops)
+{
+	mutex_lock(&bpf_preload_maps_lock);
+	list_add_tail(&ops->list, &bpf_preload_map_providers);
+	mutex_unlock(&bpf_preload_maps_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_maps_register);
+
+/**
+ * bpf_preload_maps_unregister - Unregister a preloaded bpffs map provider
+ * @ops: previously registered provider descriptor
+ *
+ * Prevents future init_user_ns bpffs mounts from invoking @ops->preload() and
+ * waits for any in-flight mount using @ops to finish. Existing pinned dentries
+ * are left intact. May sleep; must not be called from @ops->preload() or under
+ * a lock acquired by @ops->preload().
+ */
+void bpf_preload_maps_unregister(struct bpf_preload_map_ops *ops)
+{
+	mutex_lock(&bpf_preload_maps_lock);
+	list_del_init(&ops->list);
+	mutex_unlock(&bpf_preload_maps_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_maps_unregister);
+
 static bool bpf_preload_mod_get(void)
 {
 	/* If bpf_preload.ko wasn't loaded earlier then load it now.
@@ -1154,8 +1205,6 @@ static void bpf_preload_mod_put(void)
 		module_put(bpf_preload_ops->owner);
 }
 
-static DEFINE_MUTEX(bpf_preload_lock);
-
 static int populate_bpffs(struct dentry *parent)
 {
 	struct bpf_preload_info objs[BPF_PRELOAD_LINKS] = {};
@@ -1186,6 +1235,44 @@ static int populate_bpffs(struct dentry *parent)
 	bpf_preload_mod_put();
 out:
 	mutex_unlock(&bpf_preload_lock);
+
+	if (parent->d_sb->s_user_ns == &init_user_ns) {
+		struct bpf_preload_map_ops *mops;
+
+		mutex_lock(&bpf_preload_maps_lock);
+		list_for_each_entry(mops, &bpf_preload_map_providers, list) {
+			struct bpf_preload_map_info *maps;
+			int map_err;
+
+			if (!mops->num_maps || !try_module_get(mops->owner))
+				continue;
+
+			maps = kcalloc(mops->num_maps, sizeof(*maps), GFP_KERNEL);
+			if (!maps) {
+				if (!err)
+					err = -ENOMEM;
+				module_put(mops->owner);
+				break;
+			}
+
+			map_err = mops->preload(maps);
+			for (i = 0; !map_err && i < mops->num_maps; i++) {
+				if (!maps[i].map)
+					continue;
+				bpf_map_inc_with_uref(maps[i].map);
+				map_err = bpf_pin_map_in_bpffs(parent,
+							     maps[i].map_name,
+							     maps[i].map);
+				if (map_err)
+					bpf_map_put_with_uref(maps[i].map);
+			}
+			kfree(maps);
+			module_put(mops->owner);
+			if (map_err && !err)
+				err = map_err;
+		}
+		mutex_unlock(&bpf_preload_maps_lock);
+	}
 	return err;
 }
 
diff --git a/kernel/bpf/preload/bpf_preload.h b/kernel/bpf/preload/bpf_preload.h
index f065c91213a0..aedd9eedef82 100644
--- a/kernel/bpf/preload/bpf_preload.h
+++ b/kernel/bpf/preload/bpf_preload.h
@@ -2,6 +2,12 @@
 #ifndef _BPF_PRELOAD_H
 #define _BPF_PRELOAD_H
 
+#include <linux/list.h>
+
+struct bpf_link;
+struct bpf_map;
+struct module;
+
 struct bpf_preload_info {
 	char link_name[16];
 	struct bpf_link *link;
@@ -13,4 +19,32 @@ struct bpf_preload_ops {
 };
 extern struct bpf_preload_ops *bpf_preload_ops;
 #define BPF_PRELOAD_LINKS 2
+
+/*
+ * Map entry filled by bpf_preload_map_ops->preload() for bpffs pinning.
+ * @map_name must be a NUL-terminated single-component name; NULL @map entries
+ * are skipped. @map is a borrowed pointer: bpffs takes its own uref via
+ * bpf_map_inc_with_uref() and never puts the provider's reference.
+ */
+struct bpf_preload_map_info {
+	char map_name[32];
+	struct bpf_map *map;
+};
+
+/*
+ * Provider of maps pinned into newly mounted init_user_ns bpffs instances.
+ * @preload receives a zeroed array of @num_maps entries while holding an
+ * internal mutex and sb->s_umount, so it must not register/unregister
+ * providers, mount bpffs, or take locks held across unregistration. Both the
+ * ops struct and any returned maps must remain valid until
+ * bpf_preload_maps_unregister() returns.
+ */
+struct bpf_preload_map_ops {
+	struct list_head list;
+	int (*preload)(struct bpf_preload_map_info *);
+	struct module *owner;
+	unsigned int num_maps;
+};
+void bpf_preload_maps_register(struct bpf_preload_map_ops *ops);
+void bpf_preload_maps_unregister(struct bpf_preload_map_ops *ops);
 #endif
-- 
2.98.0.rc1.299.g237ac43ce3-goog


