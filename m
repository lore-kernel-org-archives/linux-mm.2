Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF4EC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JeQBthA2
Received: by kanga.kvack.org (Postfix)
	id A68FE6B05BF; Wed,  9 Dec 2026 13:33:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A40656B05C0; Wed,  9 Dec 2026 13:33:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 956B26B05C1; Wed,  9 Dec 2026 13:33:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6384B6B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:12 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 01177C04F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:11 +0000 (UTC)
X-FDA: 85525291824.18.6A28A58
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3FF0C1C0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:10 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JeQBthA2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 35Z4ZawcKCOgLQKbNYXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35Z4ZawcKCOgLQKbNYXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841190;
	b=bjUbI/mZwXYELIhyutUbXwr6q/RO2I1N11lOrz+YGvMqJkyQFf9muGhuV13b88uOhebs6C
	pWvpCGz8akIx/KD9w1H6aLmKSPsLHalDF4+Ysc9Foxf4+eiZfuL8+PoATk8oGONfgyM+d0
	seChJHbT4SV5YfiT/7CfRbWbP0d2f2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
	b=7FXCxA1JQNCAzLPh2UY3Xq+V+rXfVJD13N5JbKtOv05M3jSAB+hp4z/VLknr+Aldc+5nAv
	dVKe2y9Fplz6a+HBbbQxkmi2gmdylGUghhzLTmznJ8v+a40kBYKsq3DlEL/JbGqtQOC+z5
	PZBThpozt5y/qeAXXnMP1gCbZlYj/2s=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JeQBthA2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 35Z4ZawcKCOgLQKbNYXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35Z4ZawcKCOgLQKbNYXQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--bgardon.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso1362833b6e.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841189; x=1797445989; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
        b=JeQBthA2dxYsAau+yGx5A08TUR/96VfzswlaPKepMEmA1tt5EUG/FWxeRCrn9NCUU5
         5+pdRQ8QbdB0q3Ham5HrQw6ETisGRATFJSUqjmVmDyYnGNtzREw30IhAOaJhsXFF9/MY
         JRKiy1y3Wf1Qg3WSNYSOvfHgrh9UnuGl2huIDXSnwsTwdWyjaB1rRTUrsn37uwRtYxxl
         YTi9J2tD3Myw3BYiUFBz8oAVElwQodALKfJHe8h8qYU847MTLq+wGEyOC10kyGZtMQut
         L3ky1MbR3GhMZsPJnu5C9UGN662Y8yz/Hfl6V3WlCoWFtrDUM7bAU2m9rt5sKL1Ivq5R
         ttnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841189; x=1797445989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
        b=oRQagAgNGxrQls15hLrc+u+st+euATr+dt3ZPHxQohXBgr6qsFLe3gy0H7l4sY+Ofa
         a+4oo4Fxqbv1EOaYNPoqJ0u+yLo+IN6uIPZYRVW+dDFsPxPj0OtGOrWdUCrE7A2M0624
         XViv5jElvvZuYozqoLJSBYhjc0Py7xmNC6V2FFjJw1vi1CIvj4KnjjhRCeAJEmIQqEI4
         0zGsZfAxkPD3oujvyQJDBNKsh3nqgGPxQAGlqhbAp9G9zgnNN9XlLDfTK5XJr86r4ijT
         1sKHsxktcWJ9+04ZxWlzXp+RfdV+uXTeqW2eyZIa8I4MAIGI3eIRHzdDl2u+lvvsfYEl
         2l7Q==
X-Forwarded-Encrypted: i=1; AL+hErHp1XXc+KmBGiPxTwQEXrgj4PE9VPnu2mr+jG6A6lXqlyck+ZpwiGJ23SgSMEZZJ0kCgwqH2Rjpkw==@kvack.org
X-Gm-Message-State: APuU4Z/1V/RO9OQFeVCHdysPyKN3mXZk/UZ1Z6TLG7MyK7Bfhg5XC8Xk
	xM3OMfZfXBwxtWCBG7Y8kgCorff2+tYdNCJmOH2XoXiumcAKL0JBcSVSrB36QDjgeZfR6+HfVOu
	Ug5KdNed10A==
X-Received: from jabjz12.prod.google.com ([2002:a05:6638:a38c:b0:624:50b2:7d52])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f48:b0:564:4d77:7051
 with SMTP id 5614622812f47-57f93e72b18mr2996452b6e.26.1796841189155; Wed, 09
 Dec 2026 10:33:09 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:27 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-9-bgardon@google.com>
Subject: [PATCH bpf-next v5 08/13] bpf, cgroup: add kernel-internal cgroup
 struct_ops attach helper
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
X-Stat-Signature: hrc7ouzifc18jwwq6cw4q4mekqw918zh
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3FF0C1C0012
X-HE-Tag: 1796841190-843453
X-HE-Meta: U2FsdGVkX1/ReUVyXJAyQT2lKCW273D/txBBJogevoqUyJ4rI+8ps/U1UCWCMbCwoi39Olqj+JZzfNC535ycbuC/zRrzpbMQAR8CmGr9pa1MIRm+WarPtDsnpup9MS6tWfNV7YqIyr0kFRMVPm2BgBtQqXJlbMiCC0+bnHuAcHJzL2IeLSMBdsZgV/q2ehwN5RNhUYLpEbEGauVT4dtsX+siyL7tgfpsVELrOcWQop11KKC9fKp9mtedsBP7Qi1BnJDXy8mdcH+q7Tn7zt4CKYQkwomV/RcM9Z4TV0Mc/DkyU423cWis+8irzVvi1FN8IpPI4s08J7Luy+GDv3aGOkbG+dNRPXDMuwKvDRI2P13BSkqp6EPjZRtzFZi7hhLkG03hAy9EhAlwYLNPfeeImk6stYdvxpyPPSycqeb4uHliSjfYXPDeEKP+gqPfRlig+4jlt/KS8RH4SZTU2cWGPpvDaIY1kPEYMlcRqMdHGTtst3fmY3ga/0ynF6WI4heWBX5S44NHyz6XguY1pe7H99x2fTOpAJXsUZR9HIYkomDGBYlTrJwQUfhohx5eV+bKm4eQbDQZfl9Oz74NlQ9mIdp1XRthwGURYutKzpQZMkMvo2AqgQYHcXuA7JoQEZi3HO5UMYFxqAjMfOl052ZGVvdSREsFmMoWyYv7VMC5z/1tsGUmTzGzsUk5NqXyW1xTm8Z5CXpvQBbIiAHkDD+y6AG8ZrlCTa/TBGeWv64mAmBkDFafkIHpLbUWBjUqLL9f+CocJSPCqcjpepVhWkZdMszb23G1zTb3rrrIB3vmRG/V1HQNZhI1Y5GU5c8KWRMObSPxn5eNcSwBo3r1/Wm5U17o5o+CF31hzdrtwMq7+bfPDwjDS8O8Gpv9R8b2f5exXYLzqhCoFjqcqkfDRzZhSuE2zN9V7czcy0o3EkcZdrUDE36F1ylm3vNWhSpPHlgCHPpB7Q+fNEQ4/A2/r+g
 UmvqQz6t
 mAz6YeD9/90ZNRuO80GBW76wnOKPFPYGvIuza4fKEH0B3mq9i00Yke+d+d3Wg1CmBRbRKysuM8VAaD0FApwVKeHxbaVO2/Vg+Hv0ThjQvU+acPZVJm6BMg2mC5i2J9hT9gc6casgiksIFlUFzPhhwQ2fJRHVHzyyEXyZbRPzSnJf1zyvYi3MWFPkE75OCKLEzRwi3ej/7+JzSasA9JjormLrB2Gth+11kMyAlKn9ru/rrCnaJdsyjEtWQB8ckY/8gVYYpXg/RcW+qFmNtKex6nlgtgEDWVZUZYkDLE53qTqhs9BhYKeBm4mi/sm2kV4BtFrY3w0a3NNn6HPihcSCsv5qht2Sy0nkCVDK7AWT7soklPv4Jdo6mIq0Z6WDTgoKqd9qjhuRizPZAe80nAHgB+tJobinIovZRrE0JP0BPznXXC8llKbArVXdKEiVJRwnOVb41YymbSb32o3WcDqIDkhKTJiUZCV2ZXFhvYKYdBHjB03+W6tRfiqyHR89njPuEiIQpKrWNMSJoTmv+n3wgLt6rdoyVcS146KCiAfQiPHMY5WIyU3xiI9ivsmCKdUWWvfp+PreAneiXYP5abTzj0/2fOJYMfs9Q1LuvVgsc8VNYJnIUD1eJnrAYRm7H22NGEugAH7AoMAKw/sICUyMfhjYX/AznkpPYA6asq9TCOGm3rOxXUJHewIWpdp8R5ijSMJZhWV0NXzGOj68lxKhxnGqwicB03kvtF4r7vpaffIXfU/F2sf4xNE2liZTAYNRz89st7ZZA0Q/iUKLWPe3NfFucWjRu5x4f7eG3c+mJkwbvor6Cm6Blm+lDsPMItWr8SZoTt8+VenB3MKRK6peBL2NAyx/dzYJu8RDfS8rYVREO0ADRqRaXEsk0sCByYklyH4mklV+UPNpq9jg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract __cgroup_bpf_struct_ops_attach() from
cgroup_bpf_struct_ops_attach() and expose a kernel-internal helper
cgroup_bpf_struct_ops_attach_cgroup() (in the BPF_INTERNAL symbol
namespace) that attaches a cgroup struct_ops map directly to a struct
cgroup * without requiring a userspace cgroupfs file descriptor.

This allows built-in / preloaded BPF struct_ops policies (such as a
built-in BPF OOM policy) to attach to the root cgroup before userspace
mounts cgroupfs, without overloading target_fd == 0 in UAPI.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch extracting cgroup_bpf_struct_ops_attach_cgroup() for
  built-in/preloaded cgroup struct_ops attachment without overloading
  target_fd == 0 in UAPI.
---
 include/linux/bpf-cgroup.h |   9 +++
 kernel/bpf/cgroup.c        | 147 +++++++++++++++++++++++++------------
 2 files changed, 109 insertions(+), 47 deletions(-)

diff --git a/include/linux/bpf-cgroup.h b/include/linux/bpf-cgroup.h
index 13a74791be46..71aeaf27b07f 100644
--- a/include/linux/bpf-cgroup.h
+++ b/include/linux/bpf-cgroup.h
@@ -135,6 +135,9 @@ static inline bool cgroup_bpf_is_struct_ops_atype(enum cgroup_bpf_attach_type at
 }
 void cgroup_bpf_struct_ops_register(int atype, u32 type_id, void *cfi_stubs, bool mult_trace);
 int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr);
+struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
+						     struct cgroup *cgrp,
+						     u32 flags);
 
 void __init cgroup_bpf_lifetime_notifier_init(void);
 
@@ -515,6 +518,12 @@ static inline int cgroup_bpf_struct_ops_attach(struct bpf_map *map,
 {
 	return -EOPNOTSUPP;
 }
+static inline struct bpf_link *
+cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map, struct cgroup *cgrp,
+				    u32 flags)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
 
 #define cgroup_bpf_enabled(atype) (0)
 #define BPF_CGROUP_RUN_SA_PROG_LOCK(sk, uaddr, uaddrlen, atype, t_ctx) ({ 0; })
diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index dba22e99197d..48e21e2cabe0 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3230,48 +3230,18 @@ static const struct bpf_link_ops cgroup_struct_ops_link_ops = {
 	.poll = cgroup_struct_ops_link_poll,
 };
 
-int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr)
+static int __cgroup_bpf_struct_ops_attach(struct bpf_map *map,
+					  struct cgroup *cgrp, u32 flags,
+					  u32 relative_fd,
+					  u64 expected_revision,
+					  struct bpf_cgroup_link *link)
 {
-	u32 flags = attr->link_create.flags;
 	u32 pl_flags = (flags & BPF_F_PREORDER) | BPF_F_ALLOW_MULTI;
 	enum cgroup_bpf_attach_type atype;
-	struct bpf_link_primer link_primer;
-	struct bpf_cgroup_link *link;
 	struct bpf_prog_list *pl = NULL;
 	struct hlist_head *progs;
-	struct cgroup *cgrp;
 	int err;
 
-	if (flags & ~BPF_F_LINK_ATTACH_MASK)
-		return -EINVAL;
-
-	/*
-	 * Attaching struct_ops to cgroup is through link only. All relative
-	 * position must be corresponding to a link id or fd.
-	 */
-	if (attr->link_create.cgroup.relative_fd && !(flags & BPF_F_LINK))
-		return -EINVAL;
-
-	link = kzalloc_obj(*link, GFP_USER);
-	if (!link)
-		return -ENOMEM;
-
-	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
-		      &cgroup_struct_ops_link_ops, NULL,
-		      attr->link_create.attach_type);
-
-	err = bpf_link_prime(&link->link, &link_primer);
-	if (err) {
-		kfree(link);
-		return err;
-	}
-
-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
-	if (IS_ERR(cgrp)) {
-		err = PTR_ERR(cgrp);
-		goto cleanup;
-	}
-
 	bpf_map_inc(map);
 	link->map = map;
 	link->cgroup = cgrp;
@@ -3288,8 +3258,7 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		goto unlock;
 	}
 
-	if (attr->link_create.cgroup.expected_revision &&
-	    attr->link_create.cgroup.expected_revision != cgrp->bpf.revisions[atype]) {
+	if (expected_revision && expected_revision != cgrp->bpf.revisions[atype]) {
 		err = -ESTALE;
 		goto unlock;
 	}
@@ -3311,7 +3280,7 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 
 	err = insert_pl_to_hlist(pl, progs, NULL, link,
 				 flags | BPF_F_ALLOW_MULTI,
-				 attr->link_create.cgroup.relative_fd, NULL);
+				 relative_fd, NULL);
 	if (err)
 		goto unlock;
 
@@ -3325,20 +3294,104 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 	static_branch_inc(&cgroup_bpf_enabled_key[atype]);
 
 	cgroup_bpf_unlock_hierarchy();
-
-	return bpf_link_settle(&link_primer);
+	return 0;
 
 unlock:
 	cgroup_bpf_unlock_hierarchy();
-
-cleanup:
 	kfree(pl);
-	if (link->cgroup) {
-		cgroup_put(link->cgroup);
-		link->cgroup = NULL;
-		bpf_map_put(link->map);
-		link->map = NULL;
+	cgroup_put(link->cgroup);
+	link->cgroup = NULL;
+	bpf_map_put(link->map);
+	link->map = NULL;
+	return err;
+}
+
+struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
+						     struct cgroup *cgrp,
+						     u32 flags)
+{
+	struct bpf_cgroup_link *link;
+	int err;
+
+	/* Relative-order flags require a relative_fd, which this helper omits. */
+	if (flags & ~BPF_F_PREORDER)
+		return ERR_PTR(-EINVAL);
+
+	/*
+	 * Unlike cgroup_bpf_struct_ops_attach() (which is only reached after
+	 * bpf_struct_ops_link_create() validates the map), kernel callers
+	 * invoke this helper directly.
+	 */
+	if (map->map_type != BPF_MAP_TYPE_STRUCT_OPS ||
+	    !bpf_struct_ops_map_cgroup_atype(map))
+		return ERR_PTR(-EINVAL);
+
+	link = kzalloc_obj(*link, GFP_KERNEL);
+	if (!link)
+		return ERR_PTR(-ENOMEM);
+
+	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
+		      &cgroup_struct_ops_link_ops, NULL, BPF_STRUCT_OPS);
+
+	cgroup_get(cgrp);
+	err = __cgroup_bpf_struct_ops_attach(map, cgrp, flags, 0, 0, link);
+	if (err) {
+		kfree(link);
+		return ERR_PTR(err);
 	}
+
+	return &link->link;
+}
+EXPORT_SYMBOL_NS_GPL(cgroup_bpf_struct_ops_attach_cgroup, "BPF_INTERNAL");
+
+int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr)
+{
+	u32 flags = attr->link_create.flags;
+	struct bpf_link_primer link_primer;
+	struct bpf_cgroup_link *link;
+	struct cgroup *cgrp;
+	int err;
+
+	if (flags & ~BPF_F_LINK_ATTACH_MASK)
+		return -EINVAL;
+
+	/*
+	 * Attaching struct_ops to cgroup is through link only. All relative
+	 * position must be corresponding to a link id or fd.
+	 */
+	if (attr->link_create.cgroup.relative_fd && !(flags & BPF_F_LINK))
+		return -EINVAL;
+
+	link = kzalloc_obj(*link, GFP_USER);
+	if (!link)
+		return -ENOMEM;
+
+	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
+		      &cgroup_struct_ops_link_ops, NULL,
+		      attr->link_create.attach_type);
+
+	err = bpf_link_prime(&link->link, &link_primer);
+	if (err) {
+		kfree(link);
+		return err;
+	}
+
+	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	if (IS_ERR(cgrp)) {
+		err = PTR_ERR(cgrp);
+		goto cleanup;
+	}
+
+	err = __cgroup_bpf_struct_ops_attach(map, cgrp, flags,
+					     attr->link_create.cgroup.relative_fd,
+					     attr->link_create.cgroup.expected_revision,
+					     link);
+	if (err)
+		goto cleanup;
+
+	return bpf_link_settle(&link_primer);
+
+cleanup:
 	bpf_link_cleanup(&link_primer);
 	return err;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


