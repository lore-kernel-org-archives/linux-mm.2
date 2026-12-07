Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08161606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJo5D97A
Received: by kanga.kvack.org (Postfix)
	id 8F39A6B05D9; Sun,  6 Dec 2026 23:42:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87CBF6B05DA; Sun,  6 Dec 2026 23:42:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71DF66B05DB; Sun,  6 Dec 2026 23:42:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 48EB46B05D9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A84211608AF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:53 +0000 (UTC)
X-FDA: 85515941826.23.B52FB05
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 08730100005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJo5D97A;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618572;
	b=sZuYUmwmDs9tcT1sNpP4qlx9Ya30l6U3tG5RODhc+eRa2N9ztSdFmD8WAm7zbFGLMWDLfJ
	faARNSG+1bsq0HXoTF8jxTb7iHjwCvN3yQ4eO/O0JidXICzm2vVHYo6p17Sm5kJfnKrTNW
	tJ9Ny7pmRb/wAii1SMoi6Ah+sB9laMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AoCJzsvJAjnRazEkkjrI0uh4dioIk4K8dcIY6PXdUEI=;
	b=5ez+YzAj9rLeopDPHgvLEm65EThKvDvJcKsBUOtlePgApwWzWSinZdNjoORqyc8JBw0XDy
	jv12oZ17F9cKrqEGJN8DLAtaxufXEQn7Di/qPyIIaxO6HAFJHzQO+V39+cjm1iE6aaKcQ5
	aFcU5rfoJPeTIGF+yLgnnX+QR7UjNj4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJo5D97A;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4D8324480A;
	Mon,  7 Dec 2026 04:42:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 770651F00A13;
	Mon,  7 Dec 2026 04:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618571;
	bh=AoCJzsvJAjnRazEkkjrI0uh4dioIk4K8dcIY6PXdUEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJo5D97AbqR5WgfTJNO7jch3uHxJBNINBSEwofhCc9Er9xngz0T802XwdK+o3Yczf
	 GPOD6Gd5Vb6+5O97Eabbz3PXef17v9KySUrgMHGBtTJJ4INYVyiajALAY6kzkxPVJT
	 kmSg72Tg5DhUimBcPf6+7FDe+BJVH4C9Dx7Ut3qf3lNQV+8L/ITExmzseWZ+4vTVb5
	 lNA1FBA5wQUw6n5KhjnkDZ7Np86boGA6tmxRl9ejbA9aoQEIVBPm1rcw85PAnCr0U4
	 wedEhpJTkCDMb/6J+GqdjshAArZpnDHisGQU10OqOyAiUltv0BxW7HpYRbO7QFlcsf
	 3sYBTI1O+xPYA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v11 29/29] MAINTAINERS: Add entry for RUNFD
Date: Mon,  7 Dec 2026 06:40:42 +0200
Message-ID: <20261207044042.3902629-30-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 08730100005
X-Rspam-User:
X-Stat-Signature: s1j65upbrtpm7g16bq9fu84b5wjdcz7u
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618571-744373
X-HE-Meta: U2FsdGVkX19p1K5/BcUXvW1niXEbXxK6J3EUrw7+USb842imyFfSTPPDhm0unlZyQJa234Aoid5AUctqyUILhDVr+VdfmTp9El6tayGjD+AELTpVgkm6xvM3r5xmVNKGiPZ0fxF0LigFph9s9irYDgHDNX3KetEKYafdA1/A3ZTT44o9jJOYFtfXLeTCPSLHOSR/Vn/EeRzJxD/VzBX1dkbhkXWiwDSViUFBIggkLLyL5YGsEuNJp96qWDePKzZCTPwujdw2w+Dwj2t34tVeP0ehwJYRSJT1E0ir2qR+ESjvkn2TP/ejI4fUG2dQD0ceQGDPVxHDQb+W7+MeEquv0XnKZhHBVG/959j2Rclp0TntQyM9AgvNyIPk74StbK7HnyPPJLyYXXA8NXKWQCu2cHjoYFRmaAsPMxeH9E3ar8Zs01X/e6FzT+ShSHXx62WkRMVKuTI7ogtyTinTtoju6sTfM3DpcrREanNjC9iCpy5eiV6H/5s4xhiUtFCfcHe86WoEj6fw/1rvU74YdSb74YcSQaUua9P9D73FpJocxkZJPOxkW53eAES+kDBGvwdcXlpwBmN3fdiZT+JU3ipGlh2nqL2iQD+Wur+SV/mmFvsQUaXAGwCyk4B88aB22yXrDyIetWCrgGAF/FPcjsGGGjo18q3oNCoyTxRl71Cakh/Xn6bPEmHOmCZMaB29mKnMSLweJVZZpTyn6J5o0C8jUJ6i2SrpdBi3/82qGuPlML2o8Lp7aLHkZAFxD3RvAP5UiOZrmTrwzrgdMJE9tZ5yQtHnr9QFqW1N6YqbRl25qpdaSxa4sHXZjvLDi0OY5/rQ4kn1jzIh652d7z9AVJKZZ9YwU1g5yPdjMg0XQ8DSheAT0gAKx+5Rv/cF0HTdQ0dlp6KOWhJAbJVu0WplxmfKGgaNmD3gF2+WIPM3CeG83Qxpf+LznOxST3szYgR2GyZx+6caNE8/b5vnd2dvza/
 C1ZAcxdZ
 PU8atk+oyrAhclOoEKFtMV7nI6uAs4ydI8OjznkPFtfuJXU94f2RUGIljjY4Y0GVeOls3xvNH5PWvDvOrekg4XMMK9sGc8PdqhKG3oD0A9OpYH9J5RgqHWwPd8jOFwV9nrIOn0GoGmFt7ikOYOO7YSu4Sg87OdIRukKovsF2u3BlR+W8PXsmiiHFdeoCNWrFWmdZWRaIx2wuz6kjLXqkNKWS+SNg0GRh5h1zCb2sWUF4cLVh7PQxkKRCgqlDvLwgmUKshZHf5fioP2ssCLqSyxFB3LMLM53V+7W2EvRpxi52hz+tMXntKhgkDO0AhAnzH6MMm/ySbUycgapssmrnW055GQpqiHacOuhWNSI9GMbuA71OOYFTJmMBlSuBoGhIPncKTIT+CXhHZnyNSUO7Q4cotNXaQvYeBzifn01KBEIH7mXBCOL8pDJOsmVaZ/66dQdcKAOHlQB7HgAY9TgIT06E23K1XjY03FJWJiq3ec8u4UkyXcfccWaS/E6kWzxxBQ47tn7b+EKUgJrN00fCJ5EekDBAA5BmfqqSIfglZBzrGj0lKEeIWg15TqdKk56aZHRmBMvWEGhu2wLOCYKd56A368wixnJNOW7+G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record maintainership and mailing list routing for runs across
their uAPI headers, core implementation, and documentation.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..da7b6a89be20 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24597,6 +24597,16 @@ L:	linux-rdma@vger.kernel.org
 S:	Maintained
 F:	drivers/infiniband/ulp/rtrs/
 
+RUNFD (CONTAINER RUN DESCRIPTORS)
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/runfd.rst
+F:	include/linux/runfd.h
+F:	include/uapi/linux/runfd.h
+F:	kernel/runfd.c
+
 RUNTIME VERIFICATION (RV)
 M:	Steven Rostedt <rostedt@goodmis.org>
 M:	Gabriele Monaco <gmonaco@redhat.com>
-- 
2.47.3


