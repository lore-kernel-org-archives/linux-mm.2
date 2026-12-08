Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A7E4606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoHc/5hF
Received: by kanga.kvack.org (Postfix)
	id B7DF46B05E6; Tue,  8 Dec 2026 09:46:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B55E76B05E7; Tue,  8 Dec 2026 09:46:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D0176B05E8; Tue,  8 Dec 2026 09:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 73F306B05E6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:58 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E69361209EA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:57 +0000 (UTC)
X-FDA: 85521092874.15.6ABB55D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5BDDE40016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:56 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JoHc/5hF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741216;
	b=X7kzxxp6dvUMCfnkLz9isvDhv2gxnbuA2z9ej1zw3CFhyKmv8nnYmMZMasSsvQ0Q0tfcys
	V5EfvqYeDQFq5fxiQ9c3+LcKpGUunLuMxG12OXhB0QtBjRbz1QhUvGxAx+gHL71+BjnEwv
	MXFqKlY5tteDxAQUaR3M9Yg4PFJ6AmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eG02IIawsQv/qvH/ypCrxtzgr4L8iug+5m+SKGUdq54=;
	b=wqnc/QkqpCK6Pea6ZiojdEa3uDR93rpqz8//023ls2Sg5QFIwCBJBHJeQh71f1c8PQ8SVM
	12JrLO+NyqGX+/6eCQAcWflSF3Kq284kP+1oQNu2hdXcdMd4opzTirA/pnKe7SCYac3A0N
	Af4HMt3xDpldhmHYtcGg3LKdKP/a+ns=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JoHc/5hF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id DBD3662616;
	Tue,  8 Dec 2026 14:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 06DC81F00A25;
	Tue,  8 Dec 2026 14:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741215;
	bh=eG02IIawsQv/qvH/ypCrxtzgr4L8iug+5m+SKGUdq54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JoHc/5hFvhBwseE2xSufkT8wYGwD6nKcwDssjEXeDHQwEEL7IAqTQ15pW6H0ErL2p
	 07ig/CZMv3w1zrzP1b4OkYE/fJ6xCvEGb2aYFDlR5i7TcbMvCWXUnciTC3iVIBaH69
	 uoQ0V3InFzHF6IBpY+dmPU5yXrdx2nrd+3deozy72lJMxUVr5veAX7SECyVPiW9SGG
	 X/Fyt9kEqXP5rLmeMZxz6ZCcE7X3fOfuw8y0oq+QIMoIQCShgG86b82KPGuslKu+OC
	 SnIw7yUVMf8JD9LPqToW7QQoem0qBPOBWZXXLHzqDAxCsLvpVQRxc/ENUfHAauUV08
	 ImePTWOolFScA==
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
Subject: [RFC PATCH v12 27/30] ioctl: Register the runfd ioctl range
Date: Tue,  8 Dec 2026 16:44:57 +0200
Message-ID: <20261208144501.1176622-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5BDDE40016
X-Stat-Signature: 9hnjn73bn8sxzszzockts594w31ziqqp
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741216-956320
X-HE-Meta: U2FsdGVkX19WOnjTZgpFddTkGma6tuwuHRplDxX4aJOqlrEb4z4MSVF140v5xwLLSI60WBtIK/sV9W8Jl+JFa2mn6j9XSMXtWCG3fwqPe4HYyOBMmazQB3yYPXlbJF7pBK27QakpYYhaHmXzsuVtpc/9URhtrM+q5jSberuUbv+K1QUZBz+FJTo1JKN3mSEGtWace6uieV1KH4ifb3ebLsSHWHsnBQQ5Im3hm+85ouJ9S3UDIhrpJ9ETHtYcSE77S0wQmhr4SDlGs0vsLZ9MH5Ddn6OZRn6/1qLnwbwcnoS+EJT+Mhi6z6jgLtWJzW0ZBnSq4iY2wXqj1KsFQDNXQ2a4VmguxgRgtxT4crnuKMWsyz8nCObLL/u9EpA6nl/MUORZNci3I13QZtYlwbCCSRKNIfKhZycq2DMAxHpJvm43MNQAfMrX72GVzjbi5nTXlVxFThXwVU+jw6VpdWDzMz34Mvq1Y8oiqjUKPbGlczwmbhGZHH7g0qOw9G1sFDDaV5FhDX55SDL6QsxPAXBMKs57BTcwm2BvpaJXKIHX3WCbUfppdiW3tD1gXhuMK3NGA9fOca7EEiEQRAynrltsQXV1D0jx7nrxYkeLtchqIyexTV8RBLqvkqA/G6Wz+1eH1JF3m7CkJQTnmHHEQM48RwjAQllGW99++JkJSNwFKGWOmBe3JwZetB/JFFlfDu3Cl1QK1PNzqsHnkD7RIeJ3GEit6KWlb0nGr62Eoeu2jnCTZjQ11iBFob1A7sVwP3Ug7SW8RYAqUEbHT/HlRajmPIS6arhUk5xODcZlPYhWIgGjyIweuttFyXD19P0uC6tLVPPQW40D+JzqAlyqSKb0g4usmSTVHmoDDtDazXplzZ0qpRC/6Rn94zTypaUUB8+V3EsCPOkl4eD0UEEoz0rDXAKak7EmyHaZmBHm6wUS9Hl7YXsAjEJaSlz6m/YlIZUpaTk/byAanYhVR3jdnsT
 kf/C9WRN
 bYE+/POGmg0Mbt3epzMvy2EF5Jdxjx1BydGhLfVFrwIHx9aHfvGBvykVbhyyg0gd14kuj+lMfo7GnVU5xAEUutRnklxkAHRl7HAuBq6e2jJ6p4iLWx9nfy9SQ36xqOhzwJigcvSLILR+ipkvn/cYEYuTBqtCuLVA2LDH2nAqY2Y+Hf+TrQVe1h4h1+HXAcuWV4ZJaN+2p93VXIfvczLJTYKt2eweBb5+GO+bCpOtWIqAjDnsDYMxHDaRoJ2GzQI+V2CTOAJiTO2cOS5ONzQNuIsPRDrGJnCxBtz4GKaf5Q9vWw5HX/Hyv/0ZXjfSSJRguuIY/l7g0ELU8fteysSRrci8aKZR1W2xiF0xafnpF3Ae2qp67Xck1uMeqfgrlS5f/ZmagP2AWVmx7YT6/2gjVEoZIUwMr16r7cMiBmTP8UGZLSq0KjFArmosAnroZKns5hPNFPgMHUiP7/loqHqFvV8tRI6WyWFz8LLjSMoDNIM5MLVQ71n5u+Wol89m9/nDeXbIB9pgbZdakXlr5kBjSfqKczlIyOftZMopnek3uWYwPbHo=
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


