Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 932D2606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AAyfPR2n
Received: by kanga.kvack.org (Postfix)
	id 65C596B05BE; Wed,  9 Dec 2026 04:41:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60DEB6B05CF; Wed,  9 Dec 2026 04:41:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 523426B05D0; Wed,  9 Dec 2026 04:41:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2C34D6B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:41:04 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 782C1A035C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:41:03 +0000 (UTC)
X-FDA: 85523950806.26.16C9925
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf28.hostedemail.com (Postfix) with ESMTP id 9EF2AC000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:41:00 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=AAyfPR2n;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf28.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809261;
	b=VEwZp5fpJqYlbwQ2UQO9jMkGmwL/HFC+fWwJlFK+8xQKIZDhsO6fNwtoRvBXToYXGom0mG
	rCRGQFPn8rQGNhNE0zBunFfj+leJ2OCnFDI02IRPY3T8gfXcEGJTbLWBzTvs34n0ts/D1i
	1NOZQT7DlQe4oUCuNVR8kNrX6AWg9Ck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5f4unJmf3BJoMd9k07bYWZcRfYawj0f+OVGECuhS3dc=;
	b=Pi+Cojf/mpPynBXEYUDRlnkDQA9at4A0JwcOeRkmycsx60/VDj62thHOuY86XfH5RGgT6y
	WImJ+pCmr7UC3gnfVViZN5aWOQB7gv8B6cPJPd7DBHTTJlL3m+aKsDOsFHF2YeDpZKlED/
	ab3MKCCzsTTpqADa8Js+GS8vbKRfX2U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=AAyfPR2n;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf28.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5f
	4unJmf3BJoMd9k07bYWZcRfYawj0f+OVGECuhS3dc=; b=AAyfPR2nFaaklYBCn+
	KXEB53JdX9sc4kJYmm/uo0d+aH41NEJiuc9CgxB97C9RiYH9VmSzbRFLfZzIqJnp
	7ZmJJT2toe6kSsOCw8spyz05MxmqYpdWxrhIbYrhjt3Ns5J3KlmPdL10HPVcIlHB
	PYIETdttpb1NWGXHbjWJeuLDE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnb1IfIhlrCwZ7OQ--.210S2;
	Wed, 09 Dec 2026 17:40:48 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong176@163.com>
Subject: Re: [PATCH] damon/lru_sort: fix div-by-zero from invalid active_mem_bp
Date: Wed,  9 Dec 2026 17:40:46 +0800
Message-Id: <20261209094046.878014-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209091543.846766-1-liujinlong176@163.com>
References: <20261209091543.846766-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnb1IfIhlrCwZ7OQ--.210S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTREFAlUUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wCxxGsZIiDmuQAA39
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: bkj9euey78ajtuzg6mf1dc4g9xy4dibr
X-Rspamd-Queue-Id: 9EF2AC000B
X-HE-Tag: 1796809260-619958
X-HE-Meta: U2FsdGVkX19q2jZL5m9d4eyrkW6mwxDZ3athjM9YMqATKM15g+hILMg4lbSiBy5+9zJ0m5qeK9yesngmvQCe1El6t0R3vrgnh7m7d0AbR5UCQooPp2jA+JNyddsuA4/Tvh5gHypk0L8Kp82G6ReuYSAU5I2qKEVhxloXDHlt+AZH5BrQhB2LY96cIiSyswSzgfluN2YQ9jDQ/+Hx6VkvI4cZ4hFGBJqZIYhEoZ+oJwg79/6qjgPXKL3hnRf9Q1s8IxCvIBivXrL5BTXqdlS3c6paRXiCvEqB+n5nLNkC+zQ/OFgMQ9GNJk+qkfY2KZwQ837z5vF5+puFrRr1/FzKLy2PMU5Kz+aO/PdQbTH2G2PHwObA0+8+gS+TUQBXk074K1tEIMYUiYmSM0FPV2yqIz0Jt/VikwezPPhQj5kkJunqdid+MtYFxsg79e/uJ20mvAKbdf170CFTv/R/y20WI8vzek640e1kZvCHmesVGX6WiuVrrOMqRk5G+rBbKdeBcpDmCYM0Q9gHPz7JQDbHzwo1g/mQr2bwnw6rz9pnhtaZ8SHG0sTiDlgkDZPYIsvHy4J7WJx7FKyyBu9KCiy8eEz5KQcezPxwgfVuu8VgJND6v9ySHk3et15O24fKwNfdqLHiAJKUVCH1ZVsQrymDDRN4QgeDXIrZ9uo/t3st0u6pxJpPWOrHepB+F3cthb4PWOdm4PsFrcwFd6B7Nrd4IatEUVvNxGV8F8XrvFh1ADxJo4giKOeuHgs4ig4ScmTuVsqDUk6KSkfysrw2KUE4kNGGr295omA7cgGEHlnJ58sp6u26s54dZ97UlpGRFiV53M1QjHXYZ3MO1IZfN7uB1kW4HRdiE4eE+0eRR1r5jct2B4sqg/qQZuXJg3X87UREj7Z59qr0YL3tDo+dBwzTlx1gzBgE5VyFe5zLY2VPeQqp2ZD6xJIxzAnYwhK4IWCw25fTlIt7DMLRC338kVb
 EYC7aJNZ
 emnUfNRi4PP5xPgSef0g+tblz05hdw6avNWxeV06+EWfR83iIMTma1XnuEOn/psOQLe/fK9+3GZRhA1D4cPFgGbGG5tBI1Ys/aHkokQxCqd4F/psazKccALkvWP/3aFRigthP8Fn2LP/rFJdKqQ/9kVFxQ16ZbYnAucZwIdVh3CtwZgjIY1Tz+c0jeouht7mBGnIIoh+MQ8gIZCNKtGNtyI21LR3gevFvVJph3FMyUGNZgpKC8fiR5B381c9/owawCsowEmuadXMp5q1/E0oSxuc5UN7VDYtodkPs0L/JHDJIjjIFAAT7Xv+UggGx23u2P4F/VF/pjj09vZbtIgaCMWAtQvD7wx0cgPaX1zWfVpqGdDywcg6/qxK4bTFHAtynpS5prFoQomnjsaexASrh2S10brLoXaoDNx3P5mO/wuCaHyFB5WAPBm8RVSws4YEQOW9IN28eraVqUPE/M/y4BWAHW6AOEIZTfxF3qAe+bja+MLqe9rh0XjEXt6mpel6Pr5v+306lwW/W6nuYLRKG6xsQyw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong176@163.com>

Please drop this patch.

The div-by-zero panic described in the commit message cannot
actually occur.  Commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a
zero-target_value check in the core layer, which catches the
wrapped value before it reaches damos_quota_score().

The exact same check in lru_sort.c was also intentionally reverted
by SJ Park in dd07497616f2 ("Revert "mm/damon/lru_sort: error out
for >10000 active_mem_bp"") after the core check was added.

I apologize for the noise.


