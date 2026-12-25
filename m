Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BF87606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 10:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Osx+BNQr
Received: by kanga.kvack.org (Postfix)
	id 4E7986B05B2; Fri, 25 Dec 2026 05:39:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BF0C6B05B3; Fri, 25 Dec 2026 05:39:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D7F76B05B4; Fri, 25 Dec 2026 05:39:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 142B66B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 05:39:41 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 73DC91C1E14
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:39:41 +0000 (UTC)
X-FDA: 85582159362.18.D27922C
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7D7B340005
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:39:38 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Osx+BNQr;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf12.hostedemail.com: domain of shawnq1@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=shawnq1@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798195179;
	b=GdYPF9gUtacr3puwGz2lK0zb8Kf4syus4+soNQlVDq2Qr6lqedUMgrKLlWuUnriiaaQ5pd
	pBooI6WsNV1MbNNmdLQGgi/TVZWSSvWg0cjBuOsObBJisdAUHH01y3bgapYHpYclPnddni
	bW9v0rZvqeqRRtUtlD/EH3y4JI66svs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798195179;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7qA3oaY4KNeW2Uhss1iYza6GFunfVTrwjVlwURT6wEo=;
	b=8pqYiTD2AQedjTqV5fm3ScBg8iQQr480i/7qAjsWF+AQaM0RCrglfulZcmsAECm1CA8XZL
	KOqKyAbbaTJlokMbwxeuqCVSxAb3oHrSmqUX+PWpB1boa9ElQBHby70tPcUgXEijhLawkq
	32m0eg39tR6qHNbQ2JJhkWRiLbEiJl0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Osx+BNQr;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf12.hostedemail.com: domain of shawnq1@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=shawnq1@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=7q
	A3oaY4KNeW2Uhss1iYza6GFunfVTrwjVlwURT6wEo=; b=Osx+BNQrFtaqIb4dn/
	xsqThCOX4fb9QDoe8xU6QPJQ2lKwe5L44Gdj6zvgM1tuj1BNqbix86EAcioSnpke
	vdJ4B2iqXtt1ZkF8N8E5BRCd33TqLUVJYAYRhqy/mDwaL11ve3hNnM2iwqaD4g73
	MBODBjTDAp0pKU0bfBxu4KsmY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5vhRy5ro6NhRg--.32958S2;
	Fri, 25 Dec 2026 18:39:30 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: peterx@redhat.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/userfaultfd: wake copied pages after result copyout faults
Date: Fri, 25 Dec 2026 10:39:29 +0000
Message-Id: <20261225103929.2552835-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayvrBXi4lOGTE7s7@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261207144353.4092886-1-shawnq1@163.com> <ayvrBXi4lOGTE7s7@zhexu-thinkpadt14gen5.rmtcaon.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H5vhRy5ro6NhRg--.32958S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUeL05UUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QJwfmsuR+JTQQAA3P
X-Rspamd-Queue-Id: 7D7B340005
X-Stat-Signature: 3x1areszur6ka1stu7nzso4yf1uuas9o
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798195178-794084
X-HE-Meta: U2FsdGVkX189Zl4tVgBPbId+LtfOctW++E/Z+UkJztKpkCstAss6c+/GzVrrWwKDLcR3QL/zcjHaFypejcbuiT40e0S93Vbaz1G996FGOOyV+BYiTpmkHCtx++oZf5utAFEIQNMuaqSvo4UV3Hv112TWi++1glYHe5ssbzq7mh5Dh9ZsOmQVIc/99GtFRUygbjFwtK4lLWLgMrYCQi1xpYi31xmEM3aUOW8EGMV1QbuwJXxfIPV+I04p3AeeOKuJJgfXNgX8el56a9S+SivD0NddUztjaziyGJ3BVOx5+EV2+gG1jAgYIpCI8/ghyvDdwtuX33qA5h90BfZpym5DfJkN9o2gq2PBiVDru8Yl+Mb4tvDrvVnp64/bHzXmw582rLpgN4Y7xKqmgEB3xfuaPpNh+YrarJRmrG8fZXWhy+YXwNYT+Q5Q1Yw3FfSrfj5lNAAc7ccPelDOxXw5BBAQiECHKBDySyU4F6u6qrydjdNybLwp6ASGZp4og0/8pT1OwwuyH68vH6z+qa3JF55SmBbl0D4uhp1j/oVevr+Jf0H1Mn5Tx8G7a30yEEdk/IRHpQyiwMOPB6IfTIBsBMCxsEJBO6GxEG0MKrAqzngdTpyqucsK1+n5Ebkf6XaUV9diU3pt/QNTJIA1ZqTFdwy08wssSvc2heI6gc/VVgreT+JGW0XNNgeh3lNraY420XrL/0W4p49mTTo4gJXuacDXXLpDI1sPf9tuct4kkvTX4vd0jQQZaE7/CxQnDVUOV7QzgFe3bK5Uew5QKEZvKGf4diRqwTCCM69ndOtmxjCSudZdEJ46VU+6S+WuRwOjxk8zikKcgnWPBUdW9dFbw0smxAaZjHPmbuVtL25XgzQKAdHA1J6TMG1iJnTUGftyACLAZ387oGFRvzlc+EbR8GP8cpe3+bjijwVJf7JlLfNnWAEMS08Guw/S6kRpTqXO8WD1wEKT2iMLSqM1y5FN+uk
 ZHODModi
 nteOcB3W0kxqSL7DAhbzjqs7gNZ2QvausKCmJPBBE9UFzIXn9N7utiXDFMPAy0ANvFdx1nEfn/7TvOHj9+eJCGoxWJCRX0ajzcjvy0iEjpVMqxd2zVL5tJEmbr7RgzP7O9c8gTp/IhY6ynSzkkFSNWL/HNWtEpTgE/3ZdhQnYlg+kgwuXdeEyzqlEg62DsLak8tSCfmzkTVmipXDrJ/bqg2BaKzafWi7N6H97ClfJbZwrIDaZgBToENrHZtYN7k/BGePHH12G6NBiTRTr5B32D5Ma6TDumMjYLl4wplwvYU4X8xKzvFFOdHP5qmwlADJRJddi6R8XTI5N0OZxRdym5K5OYByoXqNWjAjwznLE/3UaMSNzPgpi2wT1P28hfldogp2SYPaaHU/g+FQtoyqqKWtnaAEP1SrAzmJguxtgCr7ocf8vMZVsvzsuAyGgHu/tbszxaNynvLZr6u0LfNf0rFvhHfVr0W+RUOv800OOnT0Lcvc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. The reproducer intentionally passes an inaccessible result field to
UFFDIO_COPY. I have not identified a reasonable workload that does this or
evidence that the resulting failed copyout violates the userfaultfd contract
or harms another process. The destination page is installed, and the waiting
thread remains blocked until userspace explicitly wakes it.

Given that evidence, I agree the current report does not establish a kernel
defect worth fixing. Please consider the report and patch withdrawn.


