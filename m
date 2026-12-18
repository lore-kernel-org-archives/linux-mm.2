Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDD1B606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KAY3sjhy
Received: by kanga.kvack.org (Postfix)
	id A705E6B05F0; Fri, 18 Dec 2026 07:00:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A46896B05F2; Fri, 18 Dec 2026 07:00:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95C5E6B05F3; Fri, 18 Dec 2026 07:00:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 705C86B05F0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:00:32 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EC4511206E9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:31 +0000 (UTC)
X-FDA: 85556961462.01.726AAD0
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id F3D8C40013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=KAY3sjhy;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.172 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595230;
	b=jcdJ3sAVZadQ7/xVdM0ReYbcQ4Etb5qJ7JDcrM3RktWJu09NB0DpYYZuSU/A1TgQ8KP+OM
	twUcqwlEJuoZKVoezeYDvcN7oSlBtz0eDjvWvbomPyoRo4uVHIXqvpzgD3GIz7YgZP2EHX
	EcakP1vkpC6MH/1qEk20habjbN/PTNY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595230;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
	b=TLTrSCg5bJmOR5xQGLZxPJngqf/qbsaJRj27aXTH4l+Mw/KUWKyQZSGWtrKlGAz8A3Scw0
	DSMy0p9iVBtSKhQP+zcLRCcY6Mkvow3vwYixi4GuoVsCtGn+L0gWeU5k/h1YIDN8d+Y7W5
	vzw63Y3bYjmUxGxlV1J2aecgbrs5bww=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=KAY3sjhy;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.172 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so2201023eec.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595229; x=1798200029; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=KAY3sjhyQrpjGG1hgXrdNFHFsSgoDD5ms6kwTLooJXpQdz2zMyHLpamAo5JMK95wRo
         Jc3yrUSUQOathIvNxkdrzcXWxruGCUE3YTq7DCRXlEwJyN1Z0GKVZ4yGyd7/nu8+J2iO
         zJGzx3jmrQOjqreA/QkyuJLWmI7F/MoGnfto4T14PDI4DF2+2NqGLR6oJc8MP9Eg1/Xy
         UUd7kM2c0v0AYp+WaArifXsGl2RNfnyeJhHAeHByRH4A8qsDFJnRNm0cUJ3EQymE/7Ia
         jDTkrgwYjHwNMn8chnuKmHBPBXRsaoZEsWiPm5MnZd/KPvD5vbF+MJ+P7ZVHhJqGa0vI
         AhZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595229; x=1798200029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=RC6kp9RScnBzyJfBkjShWpcsrHlkmQLh4CnGpcpiVeTFnNAHcCY+HbvKyBXLgITFXj
         GRGbjxKTeHxnoQ0JRuq79G36fOqGKBAntLOhCt+cYs++4nTta/HKG9wC2noQ8DxcZrza
         cSrXm6j77DC2eJXYHCKkHc6XQEFZX/AYMjrZY4Z7B2KK0OBpbzr6/vR79RmmuH8xVBcE
         r0kOWH3lvAppSOPvt+sy4j9SYAaQSsJ+RI3+kH+EcULkzdBZkHpJ4L1Kxg6Qld19gV8O
         5p8DGnvZRqXLYx+jimDAbvUN7N7Q7EW7Bx54CaJnyIYmFw1M9zOqtyYr+ju0wiJGBjUq
         MDow==
X-Forwarded-Encrypted: i=1; AL+hErGxPu4ftODYcci3tea7Ndk4wO3fPVZqUtM2TptmHHvM72b8xWgy+/c7ah7bL2TinHJO24vKyqIy+Q==@kvack.org
X-Gm-Message-State: AB4q+uEZAJ7czh03LBJlwFMEdgyZHorH9ZdymmbWMIP1gnCVLAtG4mqu
	yY8nGb77MjksPe0yaGOXriuW7RXxTOUGkWrnLKVKyYhLlUmDrTQmBkc8S6QPLBeZr1gD
X-Gm-Gg: AZFdTZelvBM1D0h8M3/a0JUfLSmdQTgzlupQF22V+F6U0RV+JcHeBQ/3jgs4blaBAqp
	AK1xjRpVakJhg+NN+giWhAHHWnkjFFMlTAKOsqE8MJwyeCWgl3Iy4UGfmHnasivMZOUsfDw2zB/
	9Ill4FIQl1138rtfOKp4dslXVwG2vySwpA3WjelbfijU3PyShwa9aKDerCZO+p944MKzsKgkT3b
	tzHokN6caVNmDTaefF4Nv9KQzrymDQ9PfvgCV9cFoFZhFqzquOUNRIoLJ9POy9hxSMheye5t3N9
	Cu94ACUpxVkDY55wnly1wqwLl+LpH9JnnQV5j4L//YpauvflRMtiuPuDXCIz4zw8jl5GH7qhFev
	jNS0YZKOGGk/xKSEp5njs5UwkEXER2D70DhIusuvZY/t/1NQ7jxw5Zy0l+neIahlIKR+afUTqxs
	AQ/yq6eMtkKGHMGM5HboKy6cPxOuLs8qVeKLsYhXImIPKtYziv2sEAJdGbo5pLjeMasxgqaX5T8
	drBGXktm6LeMWgz18hBGXnGUL3dMdJg5v5+FpD6/+5CZnl9xcJQ5Bva0AYW/l5HWKqLPUEW2Eu2
	vycj9CYtuNo3MUhEL5PhrVqmUJ17hYvfLhiMT+4IIgD/SlvYlOJs2XDK3i5ez152O+ff3IwulAc
	hUXbZfVUMScpnEQnf7itYWTYTCmorAkplM0SUlJhnyitJ1q4K4u3FOXV6TZHWL11XkVhweezBBD
	13InWse2rlA57EMSwP2AbCEcTuqK2af3Z7Wx3hReHod4FhagCAuaWxZh493w==
X-Received: by 2002:a05:7300:cb82:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a84d788c6mr2279518eec.16.1797595228359;
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 2/6] security: kap: add the LSM ID and internal headers
Date: Fri, 18 Dec 2026 17:29:43 +0530
Message-ID: <20261218115947.11385-3-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pryypttsom58y5ffha5cem6xybzoufjj
X-Rspamd-Queue-Id: F3D8C40013
X-HE-Tag: 1797595229-725850
X-HE-Meta: U2FsdGVkX1/zCkEaFQ2lSRx5ROQsdwHSg1kD4YiofQ2XARYHi+OiKFFrzg2FfmlP/b51i9ekk5n3SY6gK0+Y4/XSElVyA5NDlIfwFcoz+eWN2d/n7L7FNL+yaBioMa3A0qSBjz2h7WAYfjgltKMxtD6VnYlCeWfFSTSCMhdnuOXt/u2pKj9yJFAfaWvEaYcz/uR8ybLMg2KUMtE3659SGzWJLvQXPckPr1aQiatFY/aLXfumfC82bHRgiyIPWjhSgUL3fH8Onu0i8H3dWj6jzZMGtG6BciNck0E+62YIggYU/pCf7zArjFjT9rB1xofII8FfODz+ttH/2gm0IWBmfXutlIL0uo5P/zZwn3KLWHtH4tn8OdeQ3XOyDHBxqWok33CVzdNdfYf+1eQ7YsXiX/oaHhXxPN801hL1phMrQb4OslPAyfBO2DX+kPumiiGfIWYnkqk0/J1vZegJV3lYF7oKr7tcTNygQ4Ra8C2NbeGfCYNn17yb9n1qoAB9Mz1tALKvH3k7CrgtkgkHyhkBPkEiCCDW6Hn9ghJbO1t2av4s8FbDW5ORv8QrACDevf+jpx03+5MwrFAhVM1ZFWfGH9e0+B/LlW7sTYUyXPGmr/Vf3QABCAbKm43vH+l4NHT7u3ehbNon+0qN6rPAVYoiyzBly6R8MzmVz6pm2FNMPcgvPAtYhHibNhbggdf2IJonmd0XlLJ/h602ou7QyHd0rGpaUoEC1emfXe+GeeZ5pCmzDfxwPfe2Dm6MukSDTCv3F3GYKfpK7DUNXic5m3qhyeEdVLFzZQa5nYGX9XDdDseJEWyBlLeSXqee6ac9LRc5bCWn3QGm2KyTX424HwBbKjER/ozIfZsQfUP7QujZl8wgRkdAEKxr/QJdYnWVvyHJW7YLqxpoqyqJ5MM6i7w1W1+ce403bW7HPu9T3u1vQLplgzNW75YrPmWsg6AtgM30Mklw1Q94/4vX1/6CZnV
 Nfbi+NM1
 mFMs4qsuZaxTpqRVuJJLNQ2/yyIJ6XwRLZK0AAnk70n3ef+MHQtDRqcCXWkjz+THgpMtyy/39iwIiNP/AvWUGkfg1dwAo7W0qwCy/bKKyzszKmIHBTAmusOtNfe1kuOjpCAC4ol8M8VGX4+h0YvM1GZuyIob7b29lRWlREyENxla86J8nDArNPSDnYC6fJNB/XFVM8//A7JRKoxvaH4fdM86p+0tT0jIgmMRphNUJ2vQm1VN4FiUvjberzoXVpql8alapi5kzx4WzkoJb8kyo/5aE5O90Cduxd6hzuQ0OmdEl1vXYhLOn/j1s3r6urpJyz6RF2uX6makgbwOWW1nAhqPWQBT2Zpt52xxRfdCjNsedOsn9hQvc0j5deqKsBckj6gfRi3OGxVlhBgqEKL/RzBUOWvbjCV/HENZXyD5/V1zJ2MvCBf4IuqRTpwbZzJk+qnzHToI/meuzLtw9+PX12T/4I/Grx4/2RSRuNDAJmX2S2hXfqzCVVzsmb/zFTvZN3siiqJfElF7u5jt4qUtv0nZKThoGXvySNziU5nGWkLEwGufP008xvPGgGyqNp1CDVzov2Z8W8SFUUj9FX3xaueqvdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve an LSM ID for KAP and add the declarations its files share.

The ID is the next free value in the target tree. It is provisional
and is for the LSM maintainers to confirm.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 include/linux/kap.h      |  16 ++++
 include/uapi/linux/lsm.h |   1 +
 security/kap/kap.h       | 160 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 177 insertions(+)
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/kap.h

diff --git a/include/linux/kap.h b/include/linux/kap.h
new file mode 100644
index 000000000..8d11d20d8
--- /dev/null
+++ b/include/linux/kap.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_KAP_H
+#define _LINUX_KAP_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_SECURITY_KAP
+int kap_check_namespace_flags(unsigned long flags, const char *operation);
+#else
+static inline int kap_check_namespace_flags(unsigned long flags, const char *operation)
+{
+	return 0;
+}
+#endif
+
+#endif /* _LINUX_KAP_H */
diff --git a/include/uapi/linux/lsm.h b/include/uapi/linux/lsm.h
index 938593dfd..7cb3d64e5 100644
--- a/include/uapi/linux/lsm.h
+++ b/include/uapi/linux/lsm.h
@@ -65,6 +65,7 @@ struct lsm_ctx {
 #define LSM_ID_IMA		111
 #define LSM_ID_EVM		112
 #define LSM_ID_IPE		113
+#define LSM_ID_KAP		114
 
 /*
  * LSM_ATTR_XXX definitions identify different LSM attributes
diff --git a/security/kap/kap.h b/security/kap/kap.h
new file mode 100644
index 000000000..bb71b1061
--- /dev/null
+++ b/security/kap/kap.h
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _SECURITY_KAP_H
+#define _SECURITY_KAP_H
+
+#include <linux/list.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#define KAP_TASK_IGROUP_NAME_LEN 64
+
+struct dentry;
+struct task_struct;
+
+enum kap_hook_kind {
+	KAP_HOOK_EXEC,
+	KAP_HOOK_FILE,
+	KAP_HOOK_SOCKET_CONNECT,
+	KAP_HOOK_CRED,
+	KAP_HOOK_IPC,
+	KAP_HOOK_NAMESPACE,
+	KAP_HOOK_DESCRIPTOR,
+	KAP_HOOK_BPF,
+	KAP_HOOK_PTRACE,
+	KAP_HOOK_PROCFS,
+	KAP_HOOK_EXECMEM,
+	KAP_HOOK_IO_URING,
+	KAP_HOOK_LAST = KAP_HOOK_IO_URING,
+};
+
+struct kap_task_state {
+	bool active;
+	u64 epoch;
+	char igroup_name[KAP_TASK_IGROUP_NAME_LEN];
+};
+
+struct kap_task_state *kap_task_state(struct task_struct *task);
+bool kap_fail_closed_kind(enum kap_hook_kind kind);
+int kap_check_current_target_why(enum kap_hook_kind kind, const char *target,
+				 const char **why);
+int kap_check_current_emit(enum kap_hook_kind kind, const void *object,
+			   const char *deny_reason, const char *allow_reason);
+int kap_check_current_target_emit(enum kap_hook_kind kind, const char *target,
+				  const char *deny_reason, const char *allow_reason);
+void kap_emit_current_event_target(enum kap_hook_kind kind, int decision,
+				   const char *reason, const char *target);
+
+/* Shared between the policy engine (igroup.c) and the control plane (kapfs.c). */
+#define KAP_MAX_NAME_LEN 63
+#define KAP_MAX_ROOT_LEN 64
+#define KAP_MAX_PREDICATE_BYTES 65536
+#define KAP_MAX_EVENTS_BYTES 65536
+/* The install document is the authority plus a few short header lines. */
+#define KAP_MAX_INSTALL_BYTES (KAP_MAX_PREDICATE_BYTES + 1024)
+
+enum kap_file_kind {
+	KAP_FILE_PROCS,
+	KAP_FILE_IGFD,
+	KAP_FILE_LINEAGE_ROOT,
+	KAP_FILE_AUTHORITY_EPOCH,
+	KAP_FILE_AUTHORITY,
+	KAP_FILE_TRANSITION,
+	KAP_FILE_MODE,
+	KAP_FILE_EVENTS,
+	KAP_FILE_EXPIRES_AT,
+	KAP_FILE_INSTALL,
+	KAP_FILE_COUNT,
+	/* Filesystem-wide, not created per igroup, so it sits past the count. */
+	KAP_FILE_DEFAULT = KAP_FILE_COUNT,
+};
+
+struct kap_igroup;
+
+struct kap_file_ctx {
+	enum kap_file_kind kind;
+	struct kap_igroup *igroup;
+};
+
+struct kap_bound_pid {
+	pid_t pid;
+	struct list_head node;
+};
+
+/*
+ * Predicates are compiled once at install, so a decision only walks an array.
+ * Patterns are interned into one pool and referenced by offset, so the whole
+ * thing is a flat allocation and a decision allocates nothing.
+ *
+ * The pool is sized to the authority document itself, so any document that is
+ * accepted can be compiled: a pattern costs strlen + 1 here and at least
+ * strlen + 2 in the document because of its surrounding quotes. Each set's
+ * patterns are laid out contiguously and walked by length, so there is no
+ * per-set entry limit either.
+ */
+struct kap_pattern_set {
+	u32 offset;
+	u32 count;
+};
+
+struct kap_compiled_authority {
+	char pool[KAP_MAX_PREDICATE_BYTES];
+	u32 pool_used;
+	struct kap_pattern_set allow[KAP_HOOK_LAST + 1];
+	struct kap_pattern_set deny[KAP_HOOK_LAST + 1];
+};
+
+struct kap_igroup {
+	char name[KAP_MAX_NAME_LEN + 1];
+	u64 epoch;
+	bool revoked;
+	bool has_sequence;
+	u64 last_sequence;
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	char authority[KAP_MAX_PREDICATE_BYTES];
+	size_t authority_len;
+	/* Expiry in Unix seconds, 0 for none. */
+	u64 expires_at;
+	/* Swapped wholesale on a successful install; NULL until the first one. */
+	struct kap_compiled_authority *compiled;
+	char events[KAP_MAX_EVENTS_BYTES];
+	size_t events_len;
+	struct kap_file_ctx files[KAP_FILE_COUNT];
+	struct list_head pids;
+	struct list_head node;
+	struct dentry *dentry;
+};
+
+struct kap_install_request {
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	u64 epoch;
+	u64 expires_at;
+	u64 sequence;
+	/* Points into the caller's buffer, which outlives this request. */
+	const char *authority;
+	bool have_root;
+	bool have_epoch;
+	bool have_expires_at;
+	bool have_transition;
+	bool have_authority;
+};
+
+extern struct list_head kap_igroups;
+extern spinlock_t kap_lock;
+extern bool kap_lsm_active;
+extern bool kap_ready;
+extern bool kap_default_closed;
+
+struct kap_igroup *kap_find_igroup_locked(const char *name);
+int kap_bind_pid_locked(struct kap_igroup *igroup, pid_t pid,
+			struct kap_bound_pid **entry);
+int kap_parse_transition_sequence(const char *payload, u64 *sequence);
+int kap_install_parse(char *payload, struct kap_install_request *req);
+int kap_authority_prepare(const char *doc, struct kap_compiled_authority **out);
+int kap_install_locked(struct kap_igroup *igroup,
+		       const struct kap_install_request *req,
+		       struct kap_compiled_authority **compiled);
+void kap_trim_newline(char *value);
+bool kap_valid_lineage_root(const char *value);
+int kap_securityfs_init(void);
+
+#endif /* _SECURITY_KAP_H */
-- 
2.43.0


