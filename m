Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E58C606A693
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwCBw23E
Received: by kanga.kvack.org (Postfix)
	id 7B1D86B05D0; Wed,  2 Dec 2026 08:49:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78A3F6B05D1; Wed,  2 Dec 2026 08:49:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CABB6B05EF; Wed,  2 Dec 2026 08:49:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E49076B05D0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:49:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6E9FE1C3442
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:49:22 +0000 (UTC)
X-FDA: 85499174964.14.D89633F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id DA4D020004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iwCBw23E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219361;
	b=oWYv1JEaY+v6UAvmJ5npJKHCTGUjOPPBSgBAQzajZ7Kt+t5M2ccUJ0M5A/1aZiM4pwKMRP
	FQUc5QwxspMPK+JUuhoLGzku6exGrQ6WwQxUPhT9uwfRTcCQvc6dNITVjpoS6F2THn2AiC
	0S5QRWPuFnsKvulioIlmRDg/lO5mXww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GmM6r2eJFMUk/+sw7gETHBDi3zrTC7kGAHxBLph+fe4=;
	b=qSQiMI6qzs6XTL/n6nMCKnDZMRZGtt436GH8fVWgk/57TTO7lMUY1iw6fT3NvW2sD0pmpf
	EGCb8Kl687fF6wBjSSG6esBR40F6YqIyChjMAL5kqxso+AI/LQgek0egfE3mKp6Fxq/GJ8
	1ycH+KwUINUAHAITxI02F3A46wTyyxo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iwCBw23E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2747E41626;
	Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C261F00893;
	Wed,  2 Dec 2026 13:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219359;
	bh=GmM6r2eJFMUk/+sw7gETHBDi3zrTC7kGAHxBLph+fe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iwCBw23EzzkuZtrFMirRWrMovsh/PZ8x6BZcVpSWbX4DBBTw5AUtCOfibQ6lU+FFp
	 IBf4yKZJdID0AQnyEgo5indWabqlI1wbLQotghy577C188xK4i9yNLFbegp4Ro0C0x
	 Bw8tp2M3tzZRA6jDjZDY+mvTVVj24BBcrvwFYGA5K/oA4uMbXjg8ttCc2y8Er1zz+j
	 e735f2KasVTeUujxoXSTLK/cr2wQpYxkBUrFupKuRkqonAT0XnXJjv9xFfmg/oYHd4
	 mNTZuk4vBTjVyAARSB7AIeUwFo38ry9PX/eow+Wg+lfcdeh8BkZbvS87GvoP9gATK8
	 lDMyTcpGNXxCw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	jbaron@akamai.com,
	linux-mm@kvack.org
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Wed,  2 Dec 2026 08:48:32 -0500
Message-ID: <2026-12-01-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201180905.2170289-1-jbaron@akamai.com>
References: <20261201180905.2170289-1-jbaron@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: DA4D020004
X-Stat-Signature: wn5z65wpec5gdny4m98uxem4az8x1a5d
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796219360-604952
X-HE-Meta: U2FsdGVkX18y6/wa0g3P1NXGtfeuDrAs8w9X7+e4b5qVaWOtiEM6mT/GnDLIXL4tloARPzZp14grRaFTSRigD8CKCacoCuvWbODGRNguGKP52PkvM67uhEuz46PlFsyqYQSddb7By9OazuSFNxEsx5yovrDHzu5QjKfH7pXWlI8/GCvQxohFbKR5CqnJuT48ByO8NpnT9lvBaB2OI3U6axJzFG6b+9QXhXQXb8ZxqwreZiwBJ7xSTp8Ufpq+tTrk2xwe4F5/NiarAU5y2Xmh0Kzn87yn9WlG2PZcWudAY6/FQXB96cOAxXl4aGGJv5Hy79OynKyHiK+Ci+GCagh3hW/YYDHKvSHVRZW2hNBYbFDMwBeWD47iQXCFU22v0X17ZzZHgN+KqZP+g+ieWWNLhCPlI0nwau7YtPByc3ZukV14GDhlfKJsnNVaIu9qoNKw8JM5acRW961bJPXRsvcIR94mmbaQ0D0Tr4obRWV5+hRGul2R8bwixepdcVcrxd6/7HO9WcGVgX+Gh1FVvIeM3HrF6PDe56aHQN2Osre5QYz5xjTCdvEM7wiGV1HWS/9XGx7sv0EymuTOrC/0Wqy6Ma/roRCupFuAtpxrbRJtGCDwCbO+7SNkBJMQ2D3k8M/wQhTm6shfzpgrSWKfOyRkWht5QsLzlNaXSdITqJy8izBs2hR2ENdvJuaMTkRPdb7T/3jFsgVfelS4aSsv/BiRoC45zIrtqQcqJiUDt49FxKwIAoBkbGcg5o/Q6me/D/cfWtkvTxJupYca5SngjGTuK5Z6kr9BCHoLfX5VOEnx8Wf/2RX8/HWPUe7ElVmlxDH4kFDXPn6sNiJxVrMNCYPFPKYn4pLUrkG+oN5iSEWMhBW4tQZ0VFmKmP+ExV9KF1JzIZ9Zptw6375gLX8i4z//1/2Ww+Q9imNeZZTc6I0whuvbDECtOZjN+zrRd9ha0iFH+ycc+YpYSPKOwWZCIQy
 0M4wXLzu
 GoVKpIbLds0nS47KeLHO+qr0mfEX2TaFrj9l5QYyp2nd9AQ5NIIDs6T/qyNRUb/nfy/QrJMcWklXD1wmdnoXM7dMLjkwo8oHXH9lEcSGsUrRL9E4fDx8/Uwqbe9GWpy4doWkPQNh4IqNU7IOliXfgrDegOB+OiLrxNv0nrt55hmluWlXkLSBlruJ0om9YsLAILcXqPSEaYWsXYY/uLiXLgMYifO8MHSvShcHnIe8sPMkv+DeZRNSl5pMv0bZZLbeDS7KKFvJHZsNiXzHaCaRUl3nxOmJZyg+Qy3IJEaKgyi9M5IIThgZXIggaV+G3dcBq2M1BAepn0l91g0PV8wkqPgum7RG0Ufn603GFkAo3Ub8IxL5OWigFL7hraZbRRAOxtDXl9fPsIZo8uaAkQ6UBE4C3S2wvJan68HOgIH0uP39ojjeTrLqg9iXMmrBjNX2AB8rm6DUvkAorFEEFZ7WNpnIAVmTUu8yomkBxSbqd1ZDtWv8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Reverting these two commits on v6.18.66 fixes it:
>
>    git revert --no-commit d73f79d1a2c2 daeffb841bb9

The revert of the c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap
restore in rollback") backport is already queued for 6.18 and 6.12. Could you
test 6.18 with only that revert, keeping the c0b495b91a47 ("mm/hugetlb:
refactor code around vmemmap_walk") backport?

Once you confirm, Muchun's adapted fix
<20261130035130.2441486-1-songmuchun@bytedance.com> will be queued for 6.18 and
6.12.

-- 
Thanks,
Sasha

