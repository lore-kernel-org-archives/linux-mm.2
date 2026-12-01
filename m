Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A80C2606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAyiewPR
Received: by kanga.kvack.org (Postfix)
	id 19A0D6B05E9; Mon, 30 Nov 2026 22:12:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14BF56B05EB; Mon, 30 Nov 2026 22:12:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 012DB6B05EC; Mon, 30 Nov 2026 22:12:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B76386B05E9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:12:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 24A83160D3A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:36 +0000 (UTC)
X-FDA: 85493941512.09.FE287EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9AC431C0004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FAyiewPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094754;
	b=4xGvAsLty7HdkxJyWeazV2SusWm+uzax/eHdW3G4ctF2YcAGYkTZ2amuDpy/lZzvq/MwHg
	4NayBj47pks5xJp3GS6pFhXUggABcR4iuAoAPKGRq1Hol2djV4NwNy1PayMVmS4k7vLebp
	1WBvwXrb90BRCRBovYdKwrVGMye3h24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nbcMXYM/F/M6nbn7I5hxoxTNIhkT2lz0KbbNX71fUiM=;
	b=JdO80qJc1ptCEa8FHKbAeW7FnazdcO7tkYz+7a6YhKfn23Pt+FlAb/9CQI0rDoQm8l6Qzu
	oKUmqJ46SVo0R3WlEXUFi6DY7GKyfIZd+WXOZkSdApaQhsA8E3t5c3QAd9SNSsQMbgWBfW
	giT5+aehtW4cOxwAclcf9nr4Odrg8bQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FAyiewPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 32292620F6;
	Tue,  1 Dec 2026 03:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1E53D1F00A17;
	Tue,  1 Dec 2026 03:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094753;
	bh=nbcMXYM/F/M6nbn7I5hxoxTNIhkT2lz0KbbNX71fUiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FAyiewPRGaW0Se9mWo7RdeTgTQtH/Qc5ngX5wjSuJvxr9ELEs7ZKkwlWbc6sF4D76
	 QgzRMPDLXsC0Isep/LCXfuaEaX/6Vp267l9iiJQUosHr5DMcCxAyENBF7Xex7lanDC
	 3TUuKC4L+MIEhqHGV12MLdJMKl27Q4l0R1sp6u2nrLuoEP1mx/TOd9LSBtW8MFh4lZ
	 KFv/DjAnNILaNF7O74ycmw7UaDKYUtk4mAu+xcXng7idAU9sF7xxYXW6Y5quPKNrcy
	 i1A8ghDwWyluzus3zB6/LgS2vAKamlm2CH/cZOYrw0QsAY5YCY3BUvN5Hd1VuPklz5
	 fAAm1i++9A4iQ==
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
Subject: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Date: Tue,  1 Dec 2026 05:10:01 +0200
Message-ID: <20261201031002.593830-30-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: sqrzb5pwk4ppu6cb78fzkttkp3kbud99
X-Rspam-User:
X-Rspamd-Queue-Id: 9AC431C0004
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094754-565508
X-HE-Meta: U2FsdGVkX199C+nd8q7A1JkXn0gvu4AGUrkD/iWbfrNwG29Xjx5KLNKko3tjJDmbD0xUpb9NuQ+6xEotGe0k/9RRRKEuCKyTsCmJVQGK09N3Jk/n8+vznCKI5w6Kb740BXtiBtGOPPep9x6nTjXvZgVkoONN2s2cwjMjR/bFsHRDCzAVC+f15FvK3elykIAvxnbcB8Sy83EelwauQMGTXWSfkNZ3DKXK0gCv978MqWnq4TIQeZotzi79+tl/2ScNTbEAJnmQs258ygbh9RcyF/wL7KwQZ5D/PTrOyW78D9/ysSk+VOR6kj7mtX7uy5M3TyjJZpd2NNHWvQQ9jk4r9D5bLJDO8qFt/GdzqtTvGz+WEZ6T0qnKWmr5kngGYWzdADiC7eJ1YDGX0/rkJjRMV8r4N2LJ/egzRQBw1KcIJ8vivIQFknzWAHDsussVjL7xQlggi67xneInguLOP4b5TpqtzsqMeQk9i2cif1GTuagXEkJen1QiJiJvpHtbhVyKzWmzYx2YXgNgXLMJzihyWATgQ27ulyRWlgOUctAZNZV5Sb64ac9lBelpNIC06z/EnRD70v8bP2AWuwRn8XGed/3AQ8qTsTob/guBle9qCdab5n2I7JVJ+gLBUvhglIqnt5Av10tSQ+wqlX7cJIv4uZt+MRmZxiulwiEnypV4sv3+TCCK5Ht+n9WVoXGcCoQHpEdOSJzb75uP3nrMKA3roq+qcSCGKh9nI6Ne/NmjyjMeXcp4IvSScPVmVswd1tJbQKzrrl6tlW18Hw7xmWmWlvoGPtU8JBsRL2PLqRzD6gC6Dh7ekGG8bQjEvK84GxjB4qZC/diB78BBSrUEYYjKDABMxeFE9LYJkFKu4Chj5eVs/Y4HscRBwswPkafijIKc3uQkQEdVBfFKBO9ytb5/24t5w5PJkM+7eeHO714hm1HAwC3Eh/E6+oywgOH7ij9SvJB96fZC7m1cihOTs36
 zT6ylDAn
 q9Q3Ko4wJ3SElwVxCZYh3tKn7EJrFcCWAqDTh1EeUF3JemmndPRa0ox+P3vnaSMIXTdGtyubCxyGqUmZl/KmLk3Or48bDtdGIp5p1pX3JNQhy65LOgUafHii/rGi4VnKJWI4ryTfN3p91Be0vCwrwRQ965fLGl+dScWCj4vHw3wJMrhFY6BAaNT4twi+xIh/H6FyA0JW5ySkb1Xyl87GpEUncw+2TkaUOUGVZu5v/oMI2hyWptjYADRa+SoCYrFH9CPOs6bWdoaWh0FWvU8hxcX9Mb6UyE1mqweV1U7POIYEu5u+8OhIbadAG1aTRVW4sZ3HIMGpF/Cn0kcAhH00NLnRhXqDvNoAgV43JHYZ7eIdqaBYWCsAH8DoISA4gIfDvzrSrDTXINHEZKVjunWDL0yKMUPHP4twwGgCsBlcLojSN5NIrCIBsR+njdKQFkIxC3LYkurqVx/DitXueUXJDuPvQB670qfMzrWbeyyazmK8+LQF9lXHGdi9es4t+mAg+PWj3ERUS2iP1T6rV99poaI0abyyOfhmQQW9m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record maintainership and mailing list routing for nsexecs across
their uAPI headers, core implementation, documentation, and selftests.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a8167..9a856e611796 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19976,6 +19976,17 @@ S:	Maintained
 F:	Documentation/core-api/symbol-namespaces.rst
 F:	scripts/nsdeps
 
+NSEXEC
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/nsexec.rst
+F:	include/linux/nsexec.h
+F:	include/uapi/linux/nsexec.h
+F:	kernel/nsexec.c
+F:	tools/testing/selftests/nsexec/
+
 NTB AMD DRIVER
 M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
-- 
2.47.3


