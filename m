Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02F25606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H/r7fqA7
Received: by kanga.kvack.org (Postfix)
	id 993D16B05B8; Wed,  9 Dec 2026 20:56:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 944BE6B05B9; Wed,  9 Dec 2026 20:56:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 833866B05C3; Wed,  9 Dec 2026 20:56:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 502296B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:56:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD05CA063E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:24 +0000 (UTC)
X-FDA: 85526408688.14.1A809D9
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf09.hostedemail.com (Postfix) with ESMTP id C659C140002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:56:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="H/r7fqA7";
	spf=pass (imf09.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796867783;
	b=mL4bepqDfjG0vvZp1gaJHneuPbmoETNACLiUtSk3KxrrMnq5+THGBKZlfXsI6at0rw5KtL
	b/6375uf1r8yp/KK/5h6iHw7pwDnQ8KWdUvZM32QB/ZA2Ite7XfuchkxjR1nz46RQiUWd4
	ZT2B3d0ZjVvHrko8WjDq54kDqounFAg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796867783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ehQQwh6e1iRNTyAcZlKU1y8TKziJ4ljylHL8Y1pma1M=;
	b=IuHOKlfY6Ejtg3mHI8GndcOikd/3HRkJOrOHqZ7C+nNnbmbOghe7hRTnboLSEPyWH5KhDF
	a6f2ZA/EC1gDM+s9qn66xuQHL49CmRFjbuuZQ8cgwtF4P/cb9/ONzeDcT0z0foJ9PZsdJv
	92jHlVGOcZAUcs2ZM+1QKuSAjterYTk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="H/r7fqA7";
	spf=pass (imf09.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eh
	QQwh6e1iRNTyAcZlKU1y8TKziJ4ljylHL8Y1pma1M=; b=H/r7fqA7o+3dw7CA2L
	V55O1FnkaufGxF9NhUgOkHRF6kz+ZUm3TFSVijIqmUqesBcCTqK9E0tk7UgSICDy
	BmMc36NmnV4NAxjXc4qFGUCSEzi52Xedn14+DRXxzOaot6v032TrCccile2n15aa
	8AWQhEVsmq+1Nl2cAZ0EvYvj4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3fyK0BhprxhWCNw--.59629S2;
	Thu, 10 Dec 2026 09:56:06 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Thu, 10 Dec 2026 09:56:02 +0800
Message-Id: <20261210015604.1486685-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fyK0BhprxhWCNw--.59629S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4fGr1ktr1rKw43Gr48WFg_yoWfCFc_ua
	4ktF98K3WkZFyaqFZF9r17Ary8ZayUZFyfua48Wr9rZ3s0ywnxur4kArWSvF1xXFs8AF43
	J3WYvFySvwnYgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Hq2tUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BYQI2saBrbvIQAA3C
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C659C140002
X-Stat-Signature: hos58i7k3reqacsn45g13xetnnqa5icg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796867780-391453
X-HE-Meta: U2FsdGVkX18C747w8W/H4e55P5Ck+8w+4shWUYLUj4rJKJfDki3P3TWT1EnI2o7cs/6tfVWX6TZlufVZGwu+V8Sy5NNrV0rSerrV53eIrkNtbmUr73NEWtbEprdvJ6TCZUavBNZ3j7tPX4B2POjOe/8Ub8TRONlWkvP8TKGMagiJkoBzVXNbvkpynCqaOaTkxyJz4+rlurghE/VnInBQCUWqDaSm04L6mP1y26l1MZOVybUWuNvEWW+y/nZ39yxYbvJgm6ZG06Ve/8+voqKQLDNJZq6SgHMtOikQKlWNmXTOT1usEKcNPPTx76qCkPf844P3pOz8LKzeZB1f2qkRH01XHM0ttBs6FhMnlfPcFtBwUgH8fbKUDK2QhFQf6jhGP5uPZcpQSIkPbaND67V5mbrrWnRnBfiKfav1HWCafmoLxCcCnzmwfumClh9tUbJN2fGafjfxvxo8n7SxvVckzjc82kqkuuVd0mLVO6hsmll8fA8UK+eeZ/vC4CGwKgeHU8973bORw8Hf0IlFTq7AJxi1JyKAlzPhtOWpkGQfCGA7lbsoOGSBeQfwtiaazNdJkDwxwvgY9oeM/0I+BxYdHKeiesQ5EbFNLYJfxnBKeX5M4TJBeztJJp3nDH48exXoGWdK/5D8/knErzAbfOks6P8RSy3RQQOuTUTtepexgCvCpu9HCcd6Vow9xOVETwlkRgXTCeAmupllcfzM/edWxM4VR5l85oG5/ct5aNZJKz6EjBa6WnyXSm9eUFXfLBHvvjJm+VNxcfjh5H5w+y5q+AvaB3K5Pd6woXmFA4b84jUhGGQiRss9JloVvpSTCQCe31/eZcOdZ5OJGOtM4JKTYlVoKNKXZirrX7kTL1Y05/LMAUm/okwej62YxEmPQF/9VbbCTVMWHyLCUSGq119vG3WejtgMYMoZxUdLN+U424bI5Q5BBrNUbBq1QAPHWHVFarnJzN96FORSp6AB3ol
 wmFamggB
 2FYmx1jALUWNwKdhWycUyn83PusTKKvcTpZyurBS3gfWhN+rgTQefpWOqV8FalyO3wZ+ogng9mLDjiTNYYZ3qqFqSl8qhGT+ytfgNXoLe/sSexwEHjFiVvqkgo4wlna7B7XBfwindngx1EsTCwFfNoSdwRc8st3WNVN9oDUJsVqkdDIIlw9zYrjn/yQX7l1Zh2596DK3scDfyEYB57Lf0Nq6ssoweHcxKG2WlsO68Ie7d8Irlrk0myh04Ln08x7bwLBnB+cseZQz1YMd6Os7HOQScs6hCqVvMNLQ9tj3gMdYnZAMCB9jVMUZD62cFPQUSJ+iC4rIFEBXuy382TyR6fki/8nrlAlPzmEToosBfOURxCCEu6BSyqtTXmwqqZJHyeS98MlUFwuGVep/wEjl4Rkl2P8AcaJB5cmpELz2OxoDrTAL42/BKeCiChlp0ahKUuwgSh1tHUIPNh8Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values
in unsigned long, which is 32 bits on 32-bit architectures.  The
products overflow under normal operating conditions with default
parameters, producing incorrect results for region age tracking,
interval auto-tuning, and region merge weighted averages.

Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
Patch 2 fixes damon_merge_two_regions().

These are independent fixes but address the same class of 32-bit
overflow.  The fixes follow the same div64_u64 pattern used in earlier
DAMON 32-bit overflow fixes.

liujinlong (2):
  damon/core: fix 32-bit overflow in age and intervals score
  damon/core: fix 32-bit overflow in region merge

 mm/damon/core.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

-- 
2.25.1


