Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0203606A69D
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 02:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsfXxPQN
Received: by kanga.kvack.org (Postfix)
	id 5F7736B05B6; Tue, 29 Dec 2026 21:54:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CEBD6B05B7; Tue, 29 Dec 2026 21:54:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BF8E6B05B8; Tue, 29 Dec 2026 21:54:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 257E06B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:54:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8C66BC0B26
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:54:51 +0000 (UTC)
X-FDA: 85599131982.16.D6E1EDD
Received: from out-41.mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	by imf29.hostedemail.com (Postfix) with ESMTP id A4FF3120012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:54:49 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fsfXxPQN;
	spf=pass (imf29.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798599289;
	b=LnPVaGlZp0Bywr7guniMRF99uMN3uV+vil0XKk8GnPItPMGdCvN9pFkDVOjv4mVq+nhRy4
	xry3wvZ3mpOPC/uhr/q4lgydUWs8EIpNX4p1xW1CRaD1cUqkY+zHjOyygwS4uLTS5ow+CN
	zrUog/te4+ucIM3bE5sx1yxaeqD6bFw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798599289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WZZm5M5O7W57t6+ryN5bfrxLC18/WrztifaZ5Livx3s=;
	b=hZmiQlXV8wK38eJCsfyiEWHSYu2kzQhxqvxg9yPXmXE3r9395FK/1TszQMucl3FXAAVFHH
	Djxk4c7KYUUWtAIvTufvrl/mvWtjjUGLJBoXJf11cPmeE6g2xnDhWxID8yQf+bDiMcTRk9
	/PAMdNF6ITEvaD3EMXMmt66tD/hRpRs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fsfXxPQN;
	spf=pass (imf29.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WZZm5M5O7W57t6+ryN5bfrxLC18/WrztifaZ5Livx3s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599288; v=1; x=1799204088;
 b=fsfXxPQNPwPlGYQo1HXKnpZ8/QMsas6ku8uEHQwKDxtc5IZUz/eVsWX1PUbIIZo/4Is/7U9r
 /mEk/zVMaq64iA7zq1pRaFLp7ormGVW0s9L6u/4vkfwRE+TGo1pdPmUdpfJvBcWPCpuzZjZsJtj
 XeFjE6Tkx2zYllkj2Ezo5i6w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5f26113412a6b853;
	Wed, 30 Dec 2026 02:54:48 +0000
X-Mizu-Trace-ID: 5f26113412a6b853
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 10:54:37 +0800
Message-Id: <20261230025437.1530882-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev> <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org> <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A4FF3120012
X-Stat-Signature: waso6j5utsw6tkkukdg7zwfe744449cx
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798599289-622957
X-HE-Meta: U2FsdGVkX1/duUA2YyT5CZbJWMMJoyQm7j8vpsdyw2C5S0kKLaom8fP4pEQn1pud7S96x8NS46T3QYsbNmRbj6s9CjH3Sddyql2X4kLyZ+WQZQ05wqEHi+EXXRiBX6JzrZ+4f2aBlCs3giWvOqvspGqW6H9iNX2nVgNYA+yazCi0M5LDgU3DL8AvArWRoUmgCebmoaGaWWABz80hBqleTLpzMJFh3IExjVre8gBNjmPu3nSFUVFZAyQvleSlYgzYuouab2BoOuJMVdmQ3ndJjsokyj2ARTqDQDq4N0Fkla9BJNNVJmQd/DTsOxvDHevaxo+Mw7Bq5GurBbSn52NSUKRdcDB12abxsv23//EscfvdcZ3BRecGCgUjdLPA8dBH/7Niy0xiCzpZqsSRHit7Wz+WeVULPg7r1i5kpp9ijOIqKlAtr18WaqreCmqsXKs6hjKQj4PAbeu8UseoEXMHEK6wAztgRYio9WDkdktW/THpy0Asy+EQUzb2FSSutZwDO3JIdwvSoyz3l8kWEPqCWpsKrfgX274KPYTcNOWTBA2dYYhyu6lM60NbqzJz/UUFZgQStDKua9T0+WoeVrxjuqtnl/hiu5I8wYVwssP6xZsl3Pf3EWUoMt5F0KcVa/aXOW+FmFpW3TlstkCVDGW+rv3f8dXuy1I4GoUSeHLuhBdAm1cZdRN4jlQudcT0m1d7LN7tjujh4B+0LNfPDuRCXGE+gbrtKZAPLHUV9Sn+f80C1lzF1+AQhhXroLK4zwKox04mdjxc35m+icG9Hc1ZUHt913aEhTJRlzRuu8QruTAmL98qk/S9Hya9UMn5hwzjJxU//exzOPz3Cy5rb9H19dXrV+4i0lEyQ4GRU4oMzvmd5zlW1VgIkm2Um689oWnkqTuZnMm34zodAsQ9qxlAtwH6W0pe57vGZLhZG5uYPr2CLYG6Bu3TNamtosYxapXMamSWEcztbA16VTb+tQr
 mlr9Pw6a
 vrQlQVrET7/FnefCvRaUraibg942jwU57YDWmUXA/NxJ/myod+lL8YHxBWChLVYvPhB/oh0c7RcUoxdOZ0GJRIIsj2YsqRpqhcm6iarbyDD+yJXojbzrrH3+TXnyjDqJy94NEXmYzeidWYD2a13kXjXGz+/Y65QWDnyrAWubkwqD1bSY0pYM2HpT/tHCldPlNqKmkcvws+hWv2f2jsGiZFQXgJBpz7BptQ2OMjlMxiSRJPCSehQLhO+o/YvBltkK7QSDwufJp0kEdTJ0dAx4H9g3GHhfb8O4l8mcJJHgThi1Prn4blWB112YNCoSiWZvFLXLmm5Bct07QNGWeO2fo27mDbTC+xGjKq88nJwUCLtC+BlHe4cU3ma4nxoKEN5j6MIC+MnMB917gh9+53VGSH1MUOvbMGsM06VryWQIuRCwLEn7g32eDCv8b5XaqAGgb3706AQU7UCyBbjHltdmscymrwGM0W5Ot6lQ3xVDYaC9gOtdBagvyWNZ1d4C2b0idwgaJPZENM+qpqP45robWxDjNqlWpvF49GkLZb3p2O3XtjEi+FdGct3RrX0TRxw1rDhiX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

[...]

> I'm presently trying to find an adequate solution which avoids adding a
> field to the vma to track corner-case readahead mmap access patterns
> and which avoids newly introducing page-table-peeking into readahead.

I had held v3 back over Christmas, as I expected many people to be on
holiday. I have now sent it:

https://lore.kernel.org/r/20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev

It does neither of the two. It also replaces the version I described in my
previous mail: it takes a fault as part of a backward walk only when it
hits the last page of an aligned block, and the extra random reads from
the table in that mail are gone. The numbers are in the cover letter.

Happy holidays,
Qiliang

