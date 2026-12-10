Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7BF5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWvMl2r1
Received: by kanga.kvack.org (Postfix)
	id DFEEC6B05C3; Wed,  9 Dec 2026 23:49:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD6D56B0628; Wed,  9 Dec 2026 23:49:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC5766B062A; Wed,  9 Dec 2026 23:49:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B99B6B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:49:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B058D802BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:49:25 +0000 (UTC)
X-FDA: 85526844690.19.0338F9F
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf19.hostedemail.com (Postfix) with ESMTP id CB94A1A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:49:23 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mWvMl2r1;
	spf=pass (imf19.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878163;
	b=j7u3pckibtKMLP8LvI0npbk20EaBKrbcBSq42yWhugdlcm5Kcxma3d9CqorIOberrHYI8m
	1Vx6cAeKhE27eoKY2LHPeelrWfeSAwmGOM4l/N/TJqzgLT5oY9AACxfWvrwflJwlwFeUsF
	xX+L64Gkck7zm/IWn+LnVFbCwgQKzvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878163;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
	b=RlWxXIp6B3ehUc7MJZASjrVAQam0S6+sIjzd/HZ0jWjLTfdzov6m0oVqFQeUGVzHdNBKN+
	6x5Fm29Hnh1/QM4vZvn7n37FZ8SVlT+9CnigpxC692tGpW5a2jM8pd157KB0oJkJA7ndoc
	IZi4x541Du6T0iQsVcfIgFZjuFi6PEg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mWvMl2r1;
	spf=pass (imf19.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso14266345ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878163; x=1797482963; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=mWvMl2r1MZVQA2Vj3GuFp0VUYmE67l9wAX682L75+haWkXLiE6tHa1wXyKhOy4c6EP
         VevEPelkdmdvxGmAYmtStowcL8syq3l59PxKYD8B+3Bxp0fYG4xREU6VUmmdn9GUwaXJ
         sTXExWCfbCvh/FVsnY/9W75KFOGPKyC8XJ4/+tSZgw9Hw1lKHuzH2VsGtQOa9tvesakM
         R0yQfj8jX5X57FWHXqr5xRPEQ8f29Kt/k5X1b7L/yqHqgCL7sKuiB1KY0UoUgmn7bbqh
         b1gsB5HC9SDUJsmdrQuqjYHvsE8UDNp6SN1KMsgkxLB7reIrEIorrg3iyfJZWGD0MQeS
         RGcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878163; x=1797482963;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=GaB1KZi8kjG/XDwBMG/5f0Da6+vByx9SKI0mgAqmDdm0U1tqKxxKtMZyHlK0ijffQs
         uK0Snmt7hxourlF/NdqrUQhiWflU3fsanL26V1bgFo6oaG1qOkQUS87/RUD3tzfTWaQi
         OXk8SCQm1yIZg10+VWLKK9NkL5T2wOCul2bzvlGEdKXYNN46bbx0/5XNQ8reuBMWpnMK
         8Px+xyAoEE+M9byusv+7vJAljIgbBRB6QchuIUSsXRjZzNO7I46oVLebqxiZTQuItEGP
         akON16gmYL5p0VjveIJ/+X5uicsNrKBW93RxReZLRor7M55B229bmlT5+MjosFE85pg7
         prpQ==
X-Forwarded-Encrypted: i=1; AL+hErHVVJ5PpHdpsFIBODVNDGa7hGF4DQ0TifXenp95YiYG7HenYRNaxmiTPwG4J0F3uBmrlw6bWzR63w==@kvack.org
X-Gm-Message-State: AB4q+uH2SInjci+ldatiq5wgd6nbobK5Gbgi+OmVQVucPNhvFKa5CGwr
	Ab4rvXewgsR3xYgZnO+oXV2YgMhA2TCKOoeqz6iZud1RX+zW/U7PtSLJ
X-Gm-Gg: AZFdTZfkYzlvwSo/AU7lDqLlC70jAa9qBHz9UIFlusxQgtL5lCH0ShBR9Yxmz0yRCwF
	KfWVfulWxu+nIuuB4xUaigB5fonLSoQyLH9RmtmU2E7XuQfmrtxpE5Rk3kQ8W3ktwL9Qaalkif6
	vtq9/4BOF8ZRSnZv2PHUe8V3u+SIoncw6xJkOBeONK5Q8CsesZWhrvgbQKu2l92MfOxkE2iewOr
	T6w42IYhVpxLAZrm1ofcLeUMcz9cW5z2cbKTl4TKIPtqLr7Ua0vJQsBFLqT56G26xs04cDplQvy
	lRgPNlRWKFParTS5ZiDZbV6zkCIb3IM4AMGvNunczAdcFr+mgYiwErxcpjVoC8GGMAv7fgFAI3p
	jZYj3+k0XTymn3QzDCldBsVWr7HMbBkcZi3E8UZ+qVOhvVhdyczBKFsfStMeORrpbn8Sin6bfR7
	2H+rkWOuFZPQF4FaBiekm+cRTqI6sAwUoMOayXl5sHHmTOJTPNgGwxlAX/sJx7ENzNtLyZM/EQ5
	fa7LLgshCLLFMHnEAhjT9g/nrQt4jha3MJCj+Dnfdv/l32yosstQYqtStO5ic1s2hMCR+l1O8JR
	gA/lpPPHtZQiEtQ26iW8PsHCBndk2GtKppyFbMAQXDtEy+7njIySUX3dnHTt/fhjjv5ryIYw7U6
	sZpeN3xEK1RJB9JqSVwWQAlC6f4GXxeqLYQ==
X-Received: by 2002:a17:902:c405:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f42c53fb80mr50789435ad.28.1796878162476;
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7c65sm30221105ad.67.2026.12.09.20.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 04:49:21 +0000
Message-Id: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: ztgxbk6k1ps8goh6frwaqd4tbey9bmmy
X-Rspam-User:
X-Rspamd-Queue-Id: CB94A1A000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796878163-138273
X-HE-Meta: U2FsdGVkX1+Ld0POFVy95lhvTVPDcKh4ELYKsq0LezTAmWkKhRZDOoMdF4LPKMLzfI+ZvfQDA5igqh3jNdvDIIbBXGcokKgX7zpEqIhP1r7+9hIsArM7XlI+mYMTdUyT3a3zYSBgZiROBXTkSkr3BcMyP+sDDGQ8kjHmfHTO8+G6oFLTJE5MqFRE0ISKbqiIs1u6/izYL9vbOWocle1cLMv9za0XCrneIcYW6wQA1TwHFjBCBmrxwriitD89j0EU717seOAB3foQTlUCUy6vWlXjApAUUd1Ug42PRSK7HQOjm5Hkhg2XZJf4CPv7RGZOUTFIHOBtIiPXenQl2pRx48qk+lJB1sN7tM79UaxVnwqkdaDPfW+ufhkbvwyOIPROoe8QqkYJtw8fahYIZuJiOxJ+Vrt+f6yYKwT7HgPJlyAUiO6P0iC/o1GeywiXGbMN9Y0FDv7iz78SAzYcvSz39wTRIT/tSFrYDHumeCsera06Zcbw4u3VvEnQ3ntq4YbL3x5j20bk6JUDve8NKplIIIloFdLUKytdGuf6shw6SVpHGdMhVzXj4LQR2X/YBFO+zo+PnRDhD77nYWoVM5DODOqUWRmD86rLcy/cIXlvEAGBbRS7/wP+vP3ZCvrQesYq8bF+VPzJmmzNRlhicdAcs5bv7tyfDgJZpBxBKk8SE7Sn7YeUqGtWMX8jDnSzdHcMjOSKA1yDc7QK1hb3sEjpczVHeKtIzsGOm1vKCj779rCN/bmm+lMKNaAQuMw64QHWhnYzkIYTnSkkDiLpbsG+1EjQ0FImD+gWhcSkWsBmcdrNgX4QkoRTjI88CoOg4Y/FD9vDEg0DS+KfFiCpo6cMvMmjZkTBwbgYamO2k9AeM4peeB01VZuugAAdN4nZ8RGTb3dzfu1X/UO/8er3r2UuVBoXw2VavZ0WcrHA/fnCD/92Nup5ofPthuoTX3bQUCMWFGGaki1Q+PmY3YyEPw8
 UsKS0Ma0
 Go3vS6gj3QZG1M3jr3EySxKCdDuMBKvcFk6mnWYx42k1gmV78I2wql8p1OTdC4wziu3nqj8DCR6kywP2op/3YQ7URgRIF+P8j3W2UAr/7fVyTypbFj4B+WZvg4y8ubhvJOHSV0Fh1gNUusCapaOhfcy3X4lzWUi5FMmIUFYtNVhdvBEsMjyeUXvdf7z4wBl+qByed81U6lzDKkreTI4xpbpVK8GsmdHqBUW3Da8x7I6Y4MP9E1SGeq2IFzXD4zUPgAG62XyZEMcfx/gHhWgif5e+iK2OaQrcMSG2/Iogit85YUhHqdxVskYrNche4oMy9S2JQJtxOJ9cWtELGvac4jI4rZx3AcZUjTJR/SVFDptTmVyWebKGIJEkrQ9BsKzYRY5SwQNZ0wz03lvoOhE6e3HXnfu3hWrb32CWrxUfsC2/RxzYPH5oCWuVWfmTgIAGsic2KDvWSgP608dT0iovAzNj8mejI7AxaBYIojxjcRWZE3F7SV/J56eMnWmdMpZG9ehfyIFqenI1A56EHe4w9kwDq13EjMAbNMq/uUbpPZTyC1Gmn4NBm8eF+dqUUvZ8c/xcQFjU3adEDWUF1AMz7cX0O03N5oXBxv97Bbs44ZuiOzdaAse0d3sznry0fN6scga0uo2u5+VUNQqumMfP+53+FMuFIcnxWTrNJq0607XmfkzF+SNnzVKBPuI7BFoic/ulwYsV5tXPcEOtlmXzaZ0QjOnaVdN8tPM8hWZnOfGNsm3QyOWLW/7gI0e7W2RWl+ecYa17Lf6mkrVNMt584BZHHl8ZQNwLhL8VdA/kxYIsMyGM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> To make BPF OOM immediately usable without requiring clang or kernel
> sources on target machines, patches 8-12 provide a built-in
> systemd-oomd style policy compiled as an lskel. It is disabled and
> unloaded by default, can be enabled at boot via
> bpf_preload_oomd.enabled=1 or at runtime via
> /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> overridden by user-loaded bpf_oom_ops policies.

Thanks. It's getting there,
but it's not quite out-of-the-box experience I was talking about.

To protect one service from the OOM killer the admin has to:

  1. build with BPF_PRELOAD=y and BPF_PRELOAD_OOMD=y
  2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
  3. mount one more bpffs. populate_bpffs() pins the maps at mount time
     only, and /sys/fs/bpf is mounted before step 2.
  4. find the id of the cgroup and write it into oomd_policies
  5. do step 4 again after a restart of the service.
     The new cgroup has a new id.

quite cumbersome.

Steps 2-5 can go away.

For example

iirc systemd keeps ManagedOOMPreference= in the user.oomd_omit and
user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
can read them and do its thing.

The unit files that people have today will start to work.

Here is what to aim for:

  the user wants to         the user does
  ------------------------  ------------------------------------------
  see the policy            bpftool link
  turn it off               BPF_LINK_DETACH, or the boot param
  load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map

Whether to default bpf-oom on/off at boot time is arguable,
but if people selected BPF_PRELOAD_OOMD=y, I think default=on is expected
and bpf_preload_oomd.enabled=0 will turn it off.

Also pls rebase

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index e4e680d..ecb5698 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}

-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* No target_fd: the root of the cgroup namespace of the caller */
+	if (attr->link_create.target_fd)
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	else
+		cgrp = cgroup_get_from_path("/");
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0b..f7b4fe5 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	bool "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach a systemd-oomd style BPF OOM policy to the root cgroup at boot.
+	  bpf_preload_oomd.enabled=0 on the kernel command line turns it off.
 endif

diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/bpf_preload_oomd.c
new file mode 100644
index 0000000..ab78684
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/init.h>
+#include <linux/module.h>
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+
+static int __init load(void)
+{
+	struct oomd_bpf *skel;
+	int err;
+
+	if (!enabled)
+		return 0;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	/* bpftool generates it with target_fd == 0 */
+	err = oomd_bpf__attach(skel);
+	if (err)
+		goto out;
+	/*
+	 * This reference keeps the policy attached. The link has an ID. The user
+	 * sees it, detaches it or updates it to another bpf_oom_ops map.
+	 */
+	err = PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd_ops_fd));
+	/* The fd can be 0 this early and skel_closenz() skips 0, see bpf_preload_kern.c */
+	close_fd(skel->links.bpf_oomd_ops_fd);
+	skel->links.bpf_oomd_ops_fd = 0;
+out:
+	oomd_bpf__destroy(skel);
+	if (err)
+		pr_warn("failed to attach the OOM policy: %d\n", err);
+	enabled = !err;
+	return err;
+}
+late_initcall_sync(load);

pw-bot: cr

