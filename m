Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F594606A683
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKMqTG+C
Received: by kanga.kvack.org (Postfix)
	id E3D4E6B05B3; Sat,  5 Dec 2026 08:48:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E145D6B05B6; Sat,  5 Dec 2026 08:48:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D03356B05B7; Sat,  5 Dec 2026 08:48:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B318B6B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:48:40 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4A99E80569
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:40 +0000 (UTC)
X-FDA: 85510059600.12.9BFF96F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id AB44240004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKMqTG+C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478518;
	b=IBMnLEqHG68N2EEr+STcBfU2lp1nKrW9tCUNKqqiJgr/dyraAGwKv3ifMSC14nJ22fHTRQ
	wRRGoqWTxeNuagvffisx2vwfjYbCnGQpb6XD8MKOvZoQuWRtt0geGYJO8ZCZUynNXnJ4DH
	Ztf2F7VI4HGPkgCATz8C8jvv2sqHPkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2XyqquD9NNigkFF6akKaGJriJhm3d0keQlGwu5bkeYE=;
	b=M2VzirJXg5VdQYRpyPOHkkqSh2YxiJmNs5yEc0KpdUjehK5BWVs0TZZXF0NbhjikHSEa3D
	VGDi8QEPQoPFIA6ce7ziR3jtBvvoCJ0Kjf4lEmvL2hpFL1/ePU9+TjQTQ825/Nfmq1IZnz
	NYUMVz6USETpweezAiurHdr68faMX+A=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKMqTG+C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 328BE61133;
	Sat,  5 Dec 2026 13:48:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 34D7C1F0092B;
	Sat,  5 Dec 2026 13:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478517;
	bh=2XyqquD9NNigkFF6akKaGJriJhm3d0keQlGwu5bkeYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKMqTG+CSlPJDDybvG5/rvHG/1zXeq3oeQD/sOKOuOqcOy/Z8QHCbiZW9IMM2QxfL
	 g2+H3orcCXLNtg1q2iezfLm1fR85yvfJrd8YV78xNDiiwMvnuCF0VD+JlA3rPvGXSi
	 s7lBmU7jJx+oNraliqeCVA24T92sDy0n/cWJywl8W1LVMaW+SYfKHeWDbpIaiLpLM+
	 nfunLz94Cyk0xHcA9kzG6VIWvT/Q2if5ERENW7FCGDja6cYOD9ejwpyeUonXN25DC0
	 8QqLlBDcmJCSPkp2IQNdgxZoH0tTREkTRyGfmeyqr0yEVVqRyLJFqrJDyiU0QtRHoE
	 8rMV94D/KTQCQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	aleksa@amutable.com,
	alex@amutable.com,
	viro@zeniv.linux.org.uk,
	ast@kernel.org,
	akpm@linux-foundation.org,
	andrii@kernel.org,
	luto@amacapital.net,
	arnd@arndb.de,
	baolin.wang@linux.alibaba.com,
	bsegall@google.com,
	brauner@kernel.org,
	daniel@iogearbox.net,
	david@kernel.org,
	dhowells@redhat.com,
	dwmw2@infradead.org,
	dave@stgolabs.net,
	dietmar.eggemann@arm.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ebiggers@kernel.org,
	georgia.garcia@canonical.com,
	giuseppe@scrivano.org,
	gnoack@google.com,
	hughd@google.com,
	ihor.solodrai@linux.dev,
	mingo@redhat.com,
	jmorris@namei.org,
	jack@suse.cz,
	jgg@nvidia.com,
	jlayton@kernel.org,
	jolsa@kernel.org,
	john.johansen@canonical.com,
	corbet@lwn.net,
	josef@toxicpanda.com,
	juri.lelli@redhat.com,
	kees@kernel.org,
	kprateek.nayak@amd.com,
	kpsingh@kernel.org,
	memxor@gmail.com,
	lennart@poettering.net,
	liam@infradead.org,
	manfred@colorfullife.com,
	martin.lau@linux.dev,
	matt@bobrowski.net,
	mgorman@suse.de,
	mhocko@suse.com,
	mic@digikod.net,
	rppt@kernel.org,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	peterz@infradead.org,
	rdunlap@infradead.org,
	serge@hallyn.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	rostedt@goodmis.org,
	vschneid@redhat.com,
	vincent.guittot@linaro.org,
	yonghong.song@linux.dev,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v10 04/28] mount: Enforce mount_too_revealing() for foreign mntns
Date: Sat,  5 Dec 2026 15:47:58 +0200
Message-ID: <20261205134759.1870065-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-5-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-5-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rgzb6537prg874q6fb4kxky89cw9xtbu
X-Rspamd-Queue-Id: AB44240004
X-HE-Tag: 1796478518-603846
X-HE-Meta: U2FsdGVkX19NrsZ13JvQrs5LgTHdJBJWvqYDxzG+UoQps3odP/C60iAUmhpRuWuJMyrNyS7QLYeH0ZPL+JsbWhUCLk6NjLPJigfXfhL/H/jbMbkyJcXyimdFtNlOZJVTRhBX1zguH64joF7KKbFdZmwme8kVldVp7+pmj5bPYyYjywl9nfIFugBpvqs6BhEI/cFMQw9Cz8c/QM0aosJ13J6VucDe9NlndHtBR2AAxtPCgGssp0ndTWAOdJNFQT6C4u5xCpHOzd0vyvkJtG7HCUtW+HTBEcgVpjJY+mrc5LJIF6IB/IjBv8H3E3BOkJYVEOqZWN53eeeuEODowxnZlVF2ul6lNQvf+0Aas9dNszunUVjyNrdQsodOmppycbZhk07lOBBNJ/M4qcGnATYFascg/M39W7FSiSuLHVdLWgReOiptPejAY5gfnWszBLYqVb7Z7DDYYV0MF9b/JEeIp+OwAwauVuBhIoGDds4FL/zKAg7JJYOtBca95vKtST1rYJW7pBFygIZWCTaswfpPsO02flaT5lsRIacAwMLwVw69GCxF+8Qq3x4MU54gfFVfawWX5oFQ0dY18uJVzwY7AZAnQ0Re0StywvcVXQPa14JjtXIiQQCRS1li6pS1HgAZyPvYUKdaPmbtfC5VZ8/5KW28LjWH+ZGwp25/PZVzF+IIX74qtahzWl983MtKaW7PP/PgYxIElKAhDrlDCXSCQOF19XCY2cRoReSUtVeeYgzdKel74bEaJKuuHD1RwrDPm8pWd8tkE5mU5BkdY/TQSxSodJVIyyrtBGKGtO6TDUOf1qVykf3tEI2sFcaHqW127Q5vAvDslCMoucAsl4mXX1vrZPF40nbnVb+sRAy3l4K7sRFJQRjsoKIauyvuvyQB8/npmcY/JPEU1QNxKh49WOikBiuOY2b475ueJ6DtRuLmezSSlEKbJZb/lf+le5voN1fCmdUHUQxYaDdSYzF
 1MtO7MWL
 4roz763sDpRJ3piPehF+zY0dYUBwmObxrMABMPpZbF0bvgVz12DmB7SQ7zG3m8NkU4KGUcby35NFd5+bE96W7qiNnsBJW6T9yG709F91DjmxldKajs7yygi6J2sIPIH1UHvq20MFoM0Cl+LQulUBg3chhiaWcTG7hPAr+Z8KF/NdB2ZMVQWwE58NGNBmOYoGx+nxtl3qISK3YO5qpaJ3svXR18GQbk0Opukq0s8Xe3nDH4+MmazHfuYEvpkXvaoxLpGaxJhbIjXsNrMK42PCtUlwjfbNsgc8QOi/TGg2PARx81tgGZZFpm8wPujMiThM6ctsnLE4vfGsSCUXHKWGT0Kg1BzihszRo6M+qHv+rHys0rDV3HjcbNUZoA/vojL02Z0KvAuFHBORdWBI1D7Q6ZB4km6BZxSbITsR5CWAk7RMxoTh6CpI2CAJ9tJdo1U9QFE8zUt4HETTwSYRIdTEWChqCWuMsiEMHcbZdanFkmtwki0rX0SnWgK4HLMd9JDPRhM6zCQjzB0xLfeM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6821,6 +6821,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		return false;
=20
 	guard(namespace_shared)();
+	guard(mount_locked_reader)();
 	hlist_for_each_entry(mnt, &ns->mnt_visible_mounts, mnt_ns_visible) {
 		const struct super_block *sb_visible =3D mnt->mnt.mnt_sb;
 		struct mount *child;
@@ -6836,8 +6837,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
 			continue;
=20
-		/* A local view of the mount flags */
-		mnt_flags =3D READ_ONCE(mnt->mnt.mnt_flags);
+		mnt_flags =3D mnt->mnt.mnt_flags;
=20
 		/* Don't miss readonly hidden in the superblock flags */
 		if (sb_rdonly(mnt->mnt.mnt_sb))
@@ -6865,7 +6865,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		list_for_each_entry(child, &mnt->mnt_mounts, mnt_child) {
 			struct inode *inode =3D child->mnt_mountpoint->d_inode;
 			/* Only worry about locked mounts */
-			if (!foreign_ns && !(READ_ONCE(child->mnt.mnt_flags) & MNT_LOCKED))
+			if (!foreign_ns && !(child->mnt.mnt_flags & MNT_LOCKED))
 				continue;
 			/* Is the directory permanently empty? */
 			if (!is_empty_dir_inode(inode))

