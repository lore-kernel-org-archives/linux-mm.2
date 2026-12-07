Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 955BD606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGoCeMsE
Received: by kanga.kvack.org (Postfix)
	id 9DDC06B05D8; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98E1F6B05D9; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 82E506B05DA; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 55D926B05D8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DAB1F1C4282
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:45 +0000 (UTC)
X-FDA: 85515941490.05.4DA491D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3A4E440009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:44 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGoCeMsE;
	spf=pass (imf27.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618564;
	b=ipBF5BFz2GQIEGZSXaKOBoQ87tQ7DPB+yy5ewMCZV3+WyNVjXRQJdeNTk/4DWYwqmG5LtE
	uZ1n8Ou5hhl4CPNuCi7/QkwLyz04IEztrksWewA+cf2YULIMdd+qQlMnJvLzlgivNvx84u
	gc/fVFp1/h/CAB4zLG50V7OO6n/4gF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eG02IIawsQv/qvH/ypCrxtzgr4L8iug+5m+SKGUdq54=;
	b=KviljfIsh3zaXR/mHrAKFVdRpJmPe2q54uxV6oRDrt/tb9DA7HtIXKtfrUPFuGebVi95Xg
	1LRE7GGpJqXvYuQq2Hfz/23W0tA/0XCjkjaQIU/IM0+iLJ6/GabEFOBvgJ+lqenqzqxYbP
	/SbS72SGuwJGEKsvWl8/OtB2vFn9mwM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGoCeMsE;
	spf=pass (imf27.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 8716B450B6;
	Mon,  7 Dec 2026 04:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B60101F00A07;
	Mon,  7 Dec 2026 04:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618563;
	bh=eG02IIawsQv/qvH/ypCrxtzgr4L8iug+5m+SKGUdq54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XGoCeMsEFH2+vh/FBsJvI7Lw8ogQfxPe6FVui9U/UlZsZepGmx3pwqf7OTvOzOde7
	 sPQMySPjAtN4imPxypUaBDcu23enXkYDfylYrCb7goWo3D2x9Qv1iJDF2d2Fx8f0jj
	 05aMzJE7BQKJCshm5SU0tc0+g4Fr6LPXxXq0KF1r+7SE53djylc7gO1r9D7kiud7ll
	 9FTzwUV0rNthv1Y5pI+kInHZ9BPXIOlfdE2qfv0TgaDrcO7zs36jAW/rcPuqQ/i8zM
	 cJxVujIIQsd4uJbXQ15b7jlljI5BjEHGsQy+y7CimfGXHNCN5QtTkX0ekSUDn18hP+
	 5Pf2Bg6M/9cbg==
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
Subject: [RFC PATCH v11 27/29] ioctl: Register the runfd ioctl range
Date: Mon,  7 Dec 2026 06:40:40 +0200
Message-ID: <20261207044042.3902629-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ec3t9jcn5ok37d98pj6b5p5nceyejoeo
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3A4E440009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796618564-636708
X-HE-Meta: U2FsdGVkX189KQ26zSGsfF0m3tKciX1u/4jTa6y1hLiIFAq0CkMA6LmYjIQaz7UEcLAraAQozuMd9d7PjT4TLvSUuOZ4lvZQCLe0oYgEjoWNIE7+DMn7s4Gy0tNWpIUXjrxiktI13bvOqVXQ6KF0392zUcOxl+QUkX5JmoUio8F62LqU/QfHLm8vFKZuljAuyY7VBxplUNx6qDeSuiogQDXeBatNGntA7tYRffnZRfr8282n11mbrdit04WTP+1cy2zL/rVjU5QQyS2G13fmKyn+iPDF1i5YkelFcwvQYp47vC+zJztv4UTBVGqazCqb2WqpJGyBMOm8Xhpf4RN8ullyVyZsV5TAHW+/ky8wpjv5/FiJl4N7RiNEVO5NYoRmHFzzqvUWFwfzyURz94FE3dBMKIKtNiqhnzcTxeN+vpoKYVUxjy5oYY/ODhhItnZ74TSAR3lVFBqLD/Jc1w8aqIvRRKtV6fpGrxYywwSzVVl+vSj88COatznku7ArcPBcWrOmGS9IORtHfWF7riTKTm+HGdgTWEGrZlTmvitNVrFamhHgsn4oOS/PuacUwKl0sMCALB4367PWmkw7qJyal9a0yKC56BX7Y0nQvoK8qWbm0zCyYmP/OUmIylWAARsMd462kquDWSgpGF55Az0AmbpOjnL6LI+ZI8uc5GSrDgZBrpFTvKXlnO0MNzg5PRbM7k8dtyKrGjPO6iY6h+tXoSmB6K3NuREQaKFns2av34p5rn+4CdbXg4sHAhgMouRCurdFaq0iNYFSW/kZBvyjk3GEsG9ZYstSmH4yTd5k56YXWJcy2cgD72GkosBlxWV9mxPmTfgLbOZG2cGAxlvrPx26rbpY9xEahhkJXDz68b5Qz6n/mQ7KZ1TStsKoSQzQYGxDMScUQ4l6SjwOmVI0WHpxKGBIriok3R5zMRbc7du5+ZVhZg9NUYlsQfZrMMzTJyfuyiUD2GkK73Upq1y
 TwBONcZW
 H1p6D1DOpf7pp6sTvNyWVb3f3KeyKWnnRPd/xFyPCChZNGcZNFpsDsJFQ8Ts0xKRCfKwHJ5im/hUkIwOp7zmxwOXsHDJloFg3jMpLkRY6dXY8ENpTGIzdIkQouNLSGCWneKGwRLkbgm/J5pELRrA7hpihzoAN9ZeNBXDaJGd0neJr1kR3VI5TMErovi16zmEfioNpoYO9gMyYsFYcRntUNXXILBzUw6Kqlznnwc5wnsaxTmK5w795rdaCgDNUXeo6wKfhE4VIC+eVsY+uYA/AGk2Rsu2dN5R7Y/7UPJpKUposgDb7uKYvKoifN+VapoFp4qIizNXY809wgxCof8ybkisDGSfnfX3b5EjDVofPMEBWRZYI2i02C6WfRRJuFryz8pEl7kCJVD15geDrsAYlWJkDdBjRbLaIAV8RuCv0nBXyzrTmlhd6VZScXkHtW8Eu4/8YdDFZiqSRCIyOo6cA99xoNiwRIrKvrxfhmQH2zvyZQttxjcNAFo6C3B9xzvMK7txdA7ZVpxbW3ctryzZM+5LwFlu6H026PNvdnOsNLw+XPNQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
runfd.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..c82674453d79 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
                                                                        <mailto:linux-hyperv@vger.kernel.org>
+0xB9  00-0F  uapi/linux/runfd.h                                        runfd uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
                                                                        <mailto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h
-- 
2.47.3


