Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B274C606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cndnsPAQ
Received: by kanga.kvack.org (Postfix)
	id 4A43E6B05DF; Fri,  4 Dec 2026 22:28:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42D506B05E1; Fri,  4 Dec 2026 22:28:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A7F26B05E2; Fri,  4 Dec 2026 22:28:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DF1CD6B05DF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:33 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 69FFC1C3B51
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:33 +0000 (UTC)
X-FDA: 85508496906.09.513C1CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id BBC6C14000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cndnsPAQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441311;
	b=mZ6y7dBhx5k+AmlMRiCivAtYQavbvCq5tWEWflIQod1U0jIxAZDUvuxOKAdC+r57cKjx11
	sejL8EK3OXAD7fW2cprswWsloy80dH9LpKShejL31lgLKG9CGfJPqn8hko1oj8hLd8A0W2
	o5C2Ed+a1JAuiC4uffulb/lIrUgFcX0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JcpHI7PZoWHcyw+LnyRq4uP07RBHSMOUQb8D6tVTY4c=;
	b=0dkY8lvcuq4Q5okjakHRGvmQDo/gi1GB2EDlGkn5IHxc8CtyLxcLMi6fpNAfXWYlSb7RPI
	RxJkrFj0vmj73qjHECNsbeU61qe2hGyf2tR6Ho8tVGrVWNLHtd1jgtQ23iaujnBGU1qsaZ
	lC5RCiq9oJu/XqrY4Mg4n4+U5iAUg9Q=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cndnsPAQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 5E70E618F9;
	Sat,  5 Dec 2026 03:28:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 49A361F00A12;
	Sat,  5 Dec 2026 03:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441311;
	bh=JcpHI7PZoWHcyw+LnyRq4uP07RBHSMOUQb8D6tVTY4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cndnsPAQYKVGgRqfNAzEgG4gBMXtHAs3um7zuem46tOn0Z8E6JZY7xNNjb3kz+G19
	 gwBDdB15I6QTUqb9wiNT/gkn0bd5v5ApdYFIY6vUnzWoaQAD+6lYJpVZSGoS5lRWhR
	 qTKb6YFjMKrdBQ+/Y+lmR8Ad/UiB3lJZxXUSvXo9A1TItYl3z8+A4fhAyTgDtKPSQv
	 eK9pknKXZhVpoHRpnHN5aepq7h3WoKRDdr5vg5Oc2Tk6ZmErjPx2kj1dtVeZ4gbdc7
	 quLOyZhEvkSd0H4D80meOAiZUDitVz6TbcP8CLj1vBoApAoeIVk47Hf9guxtnuARIQ
	 4lal+udEJ+NpA==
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
Subject: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
Date: Sat,  5 Dec 2026 05:26:31 +0200
Message-ID: <20261205032633.1702772-27-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ojgr4unjfrc7sbjd4uu3wy6oxd14ahmn
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BBC6C14000C
X-HE-Tag: 1796441311-261520
X-HE-Meta: U2FsdGVkX18hXRJr/eMT6FaLtzPEXTwq/T3HIWdHfkmtlh8vYLEA2a3LY9m45SET+jVDavEmuS0HlMx/T0mESCjort1hK0fmxPdtzP+08ttB6NyjdpKcmVG7vJoDGiZKi0VcQcitzBEHcmzFENADXMY629JI57qEnAYdiathjmqGA5TvqfoqTTgvSjwbdjSOlvR1Hh1SkVfVGWVeiO34Zjm79a46G66e1EiOJ1S6SYkvWAgPPUrtzvaMVjbwy3FKqWfQOUv9GlV6m7/o+F5AxpXuUcEdJrDCLDHUR38TnBlLGqa2xdALhENcX+Vj0vvTVEYOSLyGb2PmdNKTO8ZMfXdH95DdLu8+uV91jBbdHtGCg07wYnmxOTeK62DhRkyc/Hjyc0CYWmYh7dhPQrw7uN0xBUxDazICkRNHJiJQkaoYpQjUyj3v3HA+uQnhEBnqLEToGAK2noXQKIWZ1/zOWUTPCk5pR9LbZEd1aYkuY++t8Lo3qnXQ5jHa5XweFLlHuiBmQz9OJLGGieXfXzoL6Hl2M8yj9xpM4ikWOK5slB8RYs196mlz4rFjCLAQjIsahVsPglm1yFleEsmY9jxGeWlD9MW0dsMl7bZtOW8z13Nqj4tattnH0hQkStmT5ZgDlaTmDWpdgBPrs1k3u/yAeDidgKDSG9IRC0N+L7+M+jf7Sx6fgx2P91wKxn0jxI/uv9rB/eVarC5Q2MWPd/jKdmkt7LdtUDDnDCvD+AsZptTX0gZ/iIydlhRnmrFK3snD8SMO8dCAr+xsR64Psxjf7K9npK5oxxzDUdMvwNwJ43+OdOsjq9aCeopJ2ROVFAJ9v50L0tbvs4K7NRzr+4gLE4ClbnNEK5JMbJIbvFcWDJaetDXrD4cDmPdMjnBrwGFGfQVtQPlryukpp97GuKZ/4slQT9cofpm+TVhsFmJJQv9uNqIfcLaO8UGJaaSK5FEYi+AphdOce9Ehh/m+MOu
 P4IegYXb
 RxqN4GKBmjESfPL6eRhD8+ku8GiRbKqKUUK+N7amKILdHkzWfgPj/zXOpfiMC9291GPjiUEyzt2GOSsGRpbt/4d+81yJfFh2rE8y6qHnRRru6wzDsNFB9K9IyuaFMbfCLIlTQ9/dKHDCU7RrVaZTvYxdhEUM1MLYTVBvMZSV6Z3oI3Iyap+aOOO0LTwyiagK/CBbo765/qBkD32C/4ZwtM5K3r7FqN/S+dqnI7XX0BCsyPky25L4NZZqESHzVYzZUHFfxXwEQGkbT6PJz+4zFca6jzvGwuPGTDSABB1xPeykPGx/Kmlx4eIoTezKoyvbylggDRpgnbe4bYYMp3l5pKIpcUKWDhRQKsk8C/MKzCrKvqm1ecNmlxZffWQY4U3tt539gq58fBLjGdYIka0axJPlVrxa8TtS+0Y/MCRjXFneESbqWzH3ajQtWZNOOn2YsrSC+ET3ycgPczbjiWIOfl2rXTcG9EGi0E7n+aBavAxe6e3aLQr/4YraPw8r09VsPEADXG5QM04wDNtYmDHSDSg7A+TazDPk6ClyggYlRI1embQk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..ee1f8cd048c2 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
                                                                        <mailto:linux-hyperv@vger.kernel.org>
+0xB9  00-0F  uapi/linux/runfd.h                                       runfd uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
                                                                        <mailto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h
-- 
2.47.3


