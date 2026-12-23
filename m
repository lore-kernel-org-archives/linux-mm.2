Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F873606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZoajP6
Received: by kanga.kvack.org (Postfix)
	id 83D786B05B3; Tue, 22 Dec 2026 20:49:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 819CA6B05B4; Tue, 22 Dec 2026 20:49:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72AB96B05B5; Tue, 22 Dec 2026 20:49:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3E2AD6B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:49:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 97CF11C3D03
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:49:42 +0000 (UTC)
X-FDA: 85573566204.23.2600BBC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0C03510000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:49:40 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BrZoajP6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797990581;
	b=xG8Ga8i/Mu7pyd5WciFzl/2RKIKjpRX3/PuQ65YZ69M4Zff9Hk0fz7YcQNBXr0JB1KbVzh
	raGcnJdp0DcF9+YAeQPxljLNZJ/MviJKkMPoUya5BiglbJuF7s1RqgEdIJ4vm8CXQ/v3ZK
	0W5MwNSd/PbU9JG6eyGbzwNiNfEVQ0c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797990581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=;
	b=H3t/3khSIvbw1qwVIcBsd+cBOiFWBS598t3mA5e3uypl3GA1bNcaBl8KiH0i3LTvi/U1e3
	ppWeuoHFgDWPf2QT/673OUzrTabvxy1YjYjPSbt9G+4Vk882fMjUgtv01GMUwv9856ORJ4
	/ioW6kYYfQjsR54IZEQ8DREBvFyT7tk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BrZoajP6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88B57612A3;
	Wed, 23 Dec 2026 01:49:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5B21F000D9;
	Wed, 23 Dec 2026 01:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990580;
	bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrZoajP6Vs/cF61V9JADE83mwIEhQHWH+8fSexSUXiOoBbCXC7/pcPQpz94KdDHSO
	 l05BUJy9Zip0ybhjp7aLePerQv7nQXAg6pwtNwkZoKxWnbAFT7e1T4IupZW683qfRg
	 EYHOVMo9daWxB3lob/xJ5NHkbMJWeynL4PCEPDcCeo0hi1DoofwtN02RNax88gqsqb
	 ABbXSMtfXYcnJShBdjbAAEA3olOZRJVkSD5V+EJaGHV4nty+4ybltEgMOJar2Y2wlA
	 kJraauQrp9w63+xk7bY3uAv87UM92WBRNNodExb1d/fHKWcBaUQWKl1AGWT3vTbKto
	 dHgKoKLq9OL/A==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 17:49:27 -0800
Message-ID: <20261223014928.95331-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wykbpteo5f46uczi9myfw1dhqjih4s54
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0C03510000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797990580-504574
X-HE-Meta: U2FsdGVkX1/OG7p24lj7fMl1Ejlq5e5KvsJzF79wosiWOAyYboWpR8zIz9sQxcN4NaarFLFJXnPdN988mOkQiFA8mYnNDTdOqHCRopt1rdxfjzcptmAl6UddwrdpdQGVAnhTvhqam75nydhIcpLm1snhXEsb8Ac0n7kPVYPM6GZhOGSIlihSJ9cOAlJ3GelrK/J4qVVWloAvyTwmHsNitycj2HClKcqRuq780d3+x/T66nQdPtDklKbGj6RB2dOA7kJKqxWI6uiF2dF0pmfCJPudY8oNRxxqqpa6lbc62GaPoLD1URZUKBx8Az2gEfHqqHNRLLUUGHDTxIiWRamoNSAFygfzcjfRjtwjyTW0xyV4rNfg5QUbXjX7kEBx2qidx+GAymPmGmaZBdl8vtEmybP6LhL45jkpOVNFeN2Kk/eOCENwGVEt6bHaCQGFaVdhvvX5Gb2fzhbfu2kYiyNPmNoFQu/fyLUfLWzpWhnghCaH7elAQnePtLxz3Skif+pY59S04l3eUlgoCfMTPGIq+phJJpOSX4KFwK7kRE67G5vQ31THW6NhbhiuOGioamtwrVV+hAdWF06uhMpl03ML7+JIavXzNWK9O2FmYlHUfEKGQk7pBcbSWKVbmMTTEvNbDXQfEetzw9v5L+F7JniaX+hG8vffngUN8ndoCeAJlseVCXLVqW5890xqaZuZqdbZifnndhvL48VVBDqVHPscqghZmse8MEPyAtZiJVJZTkACaSLSpsmdcelevxLGHuZhe+gV7rXWAtgthZ05hbH5528EWS/VdSNyhQM5oKKxUl02OsiBUPUgQ2uNyDibl/1WJz+t5Op02gby7j0WEpVQfreEpfVF2Sjj+b4+vSfYCaGLLFUPRckvqgXu4p8EJ6W7I7lMCn6iGf15vcSBCTdo1PCSlvR1ASS0F+e+920idSwfdraCEL1TUDilOdxnWPatnxNz/uPMF9CzrarNrWd
 /kbtSFEm
 y6gu/uDLkz9rLhV9OmPjlns1gGfo4vT1AJ0aQWlW6gFlyZbNDK5dqQwX0ZsSjhbcGGF6UoZzL5KR2sD1CmmrFZy3gZoLGgag6elLMSgENBAX4jZPbJ6e8DpwO9X50YEid9uMk03hQDVdhGo+fyBfDbcjMF+CJzLgNgd0tMnFq3bXUSjAaMCRjn9/3qlHK8dZaKi7oDCMpVefjgfjQl9cWI2WAAf++KLRLf4NGsmeuarFEhmpIV+lIhSTYbzFZNbfdjRvUZFXWk5omIqZLTWIiWJPVSFUDuxqcd/kiFMMTkXcFPP6IN8P1B8K3sRhkeDne1zoooebxtEfKMxZ98LgmRsnK+sqsso+yNQRC0anq5445LvURVR85ZLV37zHqzOe2TTxoSDArnUITSYtB6mux3D8lzlq5U3xtrnktcHffteOym4SjCc11GLoITlsepYFlIUdDNED6VSD2Dx0HFbdzcL0q59f6xKZXSWiOGeeeuLBLAskHN7yOD6UdfB+kmX2MPFCac26CAJxBNEU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 14:57:45 -0500 Pasha Tatashin <tatashin@kernel.org> wrote:

> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

+1.  It is never enough to appreciate Andrew's great works.  I hope and believe
this change to give more free space to Andrew's inbox.

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

