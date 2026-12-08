Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB876606A686
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKIft6kx
Received: by kanga.kvack.org (Postfix)
	id B7ED16B05E9; Tue,  8 Dec 2026 09:47:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B56996B05EB; Tue,  8 Dec 2026 09:47:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F6936B05EC; Tue,  8 Dec 2026 09:47:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 77B0A6B05E9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:47:10 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0913540CB6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:47:10 +0000 (UTC)
X-FDA: 85521093420.26.9BE8848
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 52503C0019
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:47:08 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XKIft6kx;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741228;
	b=fDINeOZQxyURNQRQYQLJTsTXjn3qWd8PzyI6hiMt/JMie9b4VS23WHIOhmKJrlcBXccTNi
	e8eyrnUcGHoWYLRCg/VI5hnViuS4NJVxd8Yn+Y/Wce9rV6tX/GC8MqFg/tLR85ejWEPW7H
	UPFOCElEGNVA3f0b3FdbWWtaSyYOXfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741228;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XmISujqQxyHYx7/cobP9/65F0KDqkELPV7B9XSqGDFM=;
	b=MgkYj/rnyE3pdJpqPkMKpCJAtAiPPILaT91PL1NuJxD6/fF81zV4lVW0ZIe1omx87mRwyx
	1ynuxQoi5iKmNa0I4d5Qf80V7S0gDzajMI/3fNwHOtrjv5UGGk/KGDCuylrXJS2cY/oZLK
	XHC7QCVfJREKlfV0wux5HuigfsxuQdY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XKIft6kx;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id A2000403F6;
	Tue,  8 Dec 2026 14:47:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDF291F00936;
	Tue,  8 Dec 2026 14:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741227;
	bh=XmISujqQxyHYx7/cobP9/65F0KDqkELPV7B9XSqGDFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XKIft6kxzJdLBiCFZs37uBUDPNToHMGzoOGKwB1YvkKKrogqU5LBLnvi4kc4k+6mB
	 ltwZBA6ZWMgnQdrT7iRrDaKlhuzvnHliSwvnXYNe6x3tZzopChhcBwGVNT8l+z9mOf
	 YFpEmadPaxUqf+tCHYezMeB9AhsB2CiBVnRVJpuWxQGHuYG++bd3BheFD07Uhyy6/8
	 xIFmagtnWUT5MNrc7OLfn2FMfdNCky2NfLsKYdZEIsebdNER6V6SakUo0kAd+LoeSQ
	 ssBNFTSxj6YNln85XoQ6CeAHxWVsAvj/w2qz8aPgkYHvmbkkyGikRJjyAgYjXprhs0
	 ygwQKoR54z0WQ==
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
Subject: [RFC PATCH v12 30/30] MAINTAINERS: Add entry for RUNFD
Date: Tue,  8 Dec 2026 16:45:00 +0200
Message-ID: <20261208144501.1176622-31-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 52503C0019
X-Rspamd-Server: rspam03
X-Stat-Signature: 41p9t4ccebp6ns3d6nr1ctmoq3kwsihe
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741228-882401
X-HE-Meta: U2FsdGVkX18papY8eOoY7vrcL9AybQakc5RzDO6/OIWARLwsDN0dXzHV3xYSNZe007NEyGAQvjKvXjAcdnQ0EAgerZD4yAabWVWqywTsX35hXdYC86ZAYbEbGAc//fuvAn4334slJ1HTIL7dfTXh7OQodRmlB3IwrFehZAb45hJfmVu5wrStZLxWEXdn8XAaCsHTljmD3ihYsOwiaTP82R1SE2znRonYyV0/PW6hUVJ85F2MkQkyZZzc+5PHanIF6JDKg3ShWTj6WzObxWaYLWXcQZjw1ZFj7xXVYvFdmwDXGgCXWhF8xv/k0eHbozpbtqK22Z8G41nbw+f6NmuaRr6h9LFzGCw3sMyLwBuYZOzWIiloehNFVOHnpYf/+gf8yp2//s66VdjcakMBlG/1dmNc3Y3igTHDdqwG9xeJDUne7r0siyf9SKyO2RL9vmoOAdtNFkhLW7lkpxolV4IcTyr4L8G7H89QwDL7PIx0xUvcUSeXwbLPrGgLPnkAmCP9bGa5fo7fca+WXZINB0+bve2paPnbg3psSiytKp3vYCQjCmpoal3cs7UdWhVQA6+P0KGsOSFh37v1Py21xb1UMUoBkO9usrzAboLrg8VjKnUj2LL/dLZ7DBLTYcNl39yQ4LASwy1MlFHu+OB6sjG9zd5Ssf0Bb+Ya6CJyyM1/V2+EsMxT8kBrV25of37oGKHZQvhovtDe2nziv4GbTzBvdriIU1wxaNLbPBxIFb1KOBTFiJbWZNB1ufAZep0ceFtpV5QvLN9fRsz83NwCJwFKHr3r7Lc382LebRvVYdTGGiG9QF9nq/sM19KLQGsBgGoanxSwkDJV+FystlpybbsUjnOqNoXYZuwUzXlKmXNsDwZqadJZoTCxNCNGIL1LlZxK8UVJt0mnm+MbSurzNrzMb2rtMH+E0EJ5H6DHoLtAgdI8myaAgmWy6UKy5DKlG8ubmSswcAM9xwblqpIhFuK
 kcubq+7K
 Tzf5RSNh4linyfToLCS4flPpvkTAZENx/Bt+uc8yPgTvNWnNDfaokVV3BzrlxrATG/pjYy4eXID1ikQk7QnjjO9LtdQyVbI8QG9FiePimMnujkmap4rG0eGEgK8W3aRuiS7msOMq2uRWU7059Rfanlwe4+D+cR3qTnepObUpi0QCZzYQCGM6GSbdrxytGRcgdpYPu0LFq3S0O4SzxXZscLui7/3FfxQ90sIVnb2ol9q41+e9lIsM7ierLrAvFCS6+dyT5PGkI6nyWM17tTtlfq+eVQfN+LX9bNoTySzNfNHiz5UAHU2TJpciSsHKzCPf3j/1fclxxuaF/DtELc1xrXkOJmw1v9ywLrXeb9b3iu7A1SsYDBURCgYG5bT7UbGTPsp4X7SgHNEpaYq3qytYHaZTryX6vVUJxRNuh7wOnptsT0QCp2NDnnRbNct81bHHW5NDpxnQfdQMg/Bp7Zopxum1C41RRbndE5AEFPDG8c2namUYDYeRQwdGl1eynYJjZrYEe17V3BYue0xh5SkJ/t75VC5OLxSeN5GsIDKVvBDcD6WrB8wBedOApLwG/d96BJldTrwGjiGobqaXODVYPVRvJ2mTsJeCJYU1u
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
index 2f49dfb82fa2..e131bf20dea4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24597,6 +24597,16 @@ L:	linux-rdma@vger.kernel.org
 S:	Maintained
 F:	drivers/infiniband/ulp/rtrs/
 
+RUNFD INIT
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/runfd*
+F:	include/linux/runfd.h
+F:	include/uapi/linux/runfd.h
+F:	kernel/runfd.c
+
 RUNTIME VERIFICATION (RV)
 M:	Steven Rostedt <rostedt@goodmis.org>
 M:	Gabriele Monaco <gmonaco@redhat.com>
-- 
2.47.3


