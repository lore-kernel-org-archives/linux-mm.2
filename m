Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C6B2606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:10:32 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 912526B00EF; Mon,  7 Dec 2026 21:10:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C2636B05B0; Mon,  7 Dec 2026 21:10:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B1576B05B1; Mon,  7 Dec 2026 21:10:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5CDE66B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:10:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 75DDDA0AB8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:10:30 +0000 (UTC)
X-FDA: 85519186620.22.6912D93
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4B76E14000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:10:26 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796695828;
	b=eLkeFitl5qrf03YgsguYBdrtfj1XUKWx60bdvw3W4je4SsBU47/rFf2UZogEOYshpZHeoJ
	4wJMD/A2DS2WpqyZJ589Uq4pByCjTKM6BCBm2pVRsuDVaC9U+nZGd2LKvLkZ4T5fWm9yJT
	U8IsZpUC0uOShVg6hebWVEWWpHQU+3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796695828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fw2cEvWdAmsW9of+W5XHAN8cmbHxJlpnVnztMge9OuE=;
	b=Mj2sLGoS/sCuCzlr4v3ky0YDY+yIYHI1gliG3EQ7a4kfcCQ9+5GRAIaCbH6Tcx6Y66eKUb
	fdvDwCPQ15P8ZHXioU43Zpysa9jQsRtK7B4rwnRj8vhFnc1Vhixqq3zNZ14KsflRcyZFG/
	AawNDL09TNFxuzhLT9mgSOYmh8LAzVs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk2Vd3jKKzv9WT;
	Tue,  8 Dec 2026 10:10:17 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk2Vc5S2Szv9WT;
	Tue,  8 Dec 2026 10:10:16 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 79884300D1E7;
	Tue,  8 Dec 2026 10:08:42 +0800 (CST)
Received: from [127.0.1.1] (172.25.64.90) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 8 Dec
 2026 10:10:17 +0800
From: Zhiteng Qiu <qiuzhiteng@hygon.cn>
To: "David Hildenbrand (Arm)" <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>, Ying Huang
	<ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost
	<matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul
 Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Alistair Popple
	<apopple@nvidia.com>, Xin Hao <xhao@linux.alibaba.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge
	<geshifei@hygon.cn>, Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang
	<huangsj@hygon.cn>, Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang
	<wangfengyu@hygon.cn>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
In-Reply-To: <67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org>
References: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
    <67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Date: Tue, 8 Dec 2026 10:10:10 +0800
Message-ID: <179669581073.2828982.9745832182930029527@hygon.cn>
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4B76E14000A
X-Stat-Signature: xgn9ppn61mz6ig9tuficiytw5yy53b16
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796695826-169034
X-HE-Meta: U2FsdGVkX1+fSUrQEM9lEf6OuWKcmM+C5A3OsHFCvSGsno0+nAcMVjk/F8ADw15SvAbjhDVUdW1xCuO+FIWit5ZfjJGgW2gL39O0K0UmIednVzgdIq47l1vOgzbQyiZCKgyynfDXwjFvF7Sn7qSQnscqPxIWfh/CHUQDMBRMiVvl6DV0X7ePDLBPxw1u4n6vmaczWQgLJ/uSEXhHj3MW0uZrLQw6xBlDz4B4wAV5T0xSnv0NO4sLvnuF1POFi7UOgs0YP/JKZeVv4eXVPYaEn5t78zCcg/Ig6NZXHNlvbP1CP90Gv1OeUeBECRnBjjkla4vHUvylbsrO7bSOm862zO/EscHCx1LmIcoyxO5EWM6k9M5NpHJY8ht6REN8sc1GLWy7Jaevma+7QnnMj6FFWMWPCA2iVnBXiVDCch9X5KTSQEbbL4iUEb6l51tW7CkC+8sAy9dAHw0fidDAjiCVsz94dZZz71ams79YHgV8agM0Z5bVhUYA1aPlxF98vdI8ZfPObMnY65A1kCeyC9e9NXK71XVuF0dDoTThD0C5jCB/+lqCUq3HbJdgDPh8SgZXUcWRXoMMeOorTry8D9tJhRZVjxqLQ6LcD21KxNxOwRxsVGx6x3ShCs7378iIOpPAjFHxFqAw4Gn+coFZnxUPYNdrlYh86jfGCulSwuj2Rvaz1gBFYwbJ8rDEfYws4j/l+41kysebjGIHGDWTFo+to4PaFwhxbuTleMYpi3S99sQPiwcCMWWLO48zUkqkUl5vVQhA1qkYdmtTN/u+AWcbGe//dy5TrdBrmW2z6/zMKJ66D5auTE1+EHcw0/f94ney5msbZihFevQZ+/dSIx1ulNETRhkJQkHctHe4jtX7Ao3NopJRfi8Yd5K2+Q0ydkjhOQGo1e2OyeVuQ/LjliztOytqrXULtVEqPCkWS5TzCuRylL3uoJzBVxQD5/CkvtuYKAspHc1QJi2KFpCSb1T
 CExqun55
 zxbMsoYZjFBAi13NJVnqnklWuBvGYNfNh2obdwvNVl/JEeud1gMxa2pvOyKONmBzSbuXLVxxj5HDZlzdEirZQgdkVijk8K5sCP0OJYuPkmydrzCTjSszmDcXQUhohvIgK1DkM7FoEFIk3Zlm+2pfispn1hvh1P/hOiehaztzsCMDrVwYCxmclRM/WSR+MoSMuXMKIK4HXYBQ/QnA65Vc/NI8ULguiT7b8ucG15VPV7OuP2PLp/2OV9Tk12Dioeyg+QiVReln/kfMvxTgKYXauMaGcoiZmu7wJ9ih71+UXHAWk1/xxQd4KdxDJw3dV0W3arxgdQrIxE+thxfl9opHaAV2V6Gd5ALsRej4anXu7omnW66E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> We'll soon have try_to_unmap_flush_pending():

Thanks, David. Once the helper is in the tree I rebase onto, I'll use
it in folio_migrate_ttu_flags() and drop the local #ifdef.

Thanks,
Zhiteng


