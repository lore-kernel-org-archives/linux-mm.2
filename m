Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CFF6606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDFpFU8A
Received: by kanga.kvack.org (Postfix)
	id 6B46F6B05C3; Thu, 10 Dec 2026 22:29:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63DA66B05C4; Thu, 10 Dec 2026 22:29:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52C2D6B05C5; Thu, 10 Dec 2026 22:29:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 268876B05C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:29:07 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 319F01208E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:29:05 +0000 (UTC)
X-FDA: 85530271050.04.77AF3BB
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5BA00100004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:29:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=dDFpFU8A;
	spf=pass (imf05.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959743;
	b=R/NbccB7miKOrw5YWRV7VP3OqbP6JU+qT60YbONPsZnVBWwPFOZhVMF3Rh943r6IGwBiWe
	5nwS0W4rfW0L6HPeByu37k+NoCzSu7q6lnJAgl0r64Tgc+sjeVfjzYRf5eSm/E0IPdbZZ/
	yAixj0GGBLdFLbRD+Ty2oN5MhpPIapk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/r+d7YVj/KptKFAzDEMuzR9Y+gsLFKu0VYilfU3Fx5g=;
	b=LVOPXkif+jxsEuCe1t39wgGk751SoBSE2hW7ysEmQrXvV1EFTeVNi7HivPQo3xjP1XtMwc
	RKLX9riGz8Cm/yOLraEskbAd0kfgZ15i+ESdSB7kFXF+3Kve0BFzkPGYF8aoun/0P3pME6
	T1EbidYDZ+ZcM6Fy0lM+ucNtW76qJAA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=dDFpFU8A;
	spf=pass (imf05.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/r
	+d7YVj/KptKFAzDEMuzR9Y+gsLFKu0VYilfU3Fx5g=; b=dDFpFU8Ab83Q2Q7Phu
	xI1CWYb9hh5nAU4T7KuGjxkSb4PBtHVVSBGRgT28HNW4mjVhbPxFEVwTiYN2TztL
	R//c9PXK5U2Idpeu/UhYDV29igMW0SheObK4aNOwkukNo70eJixJVonnZHNhYE0V
	r4aT+/AM1v3MkOm+44oR11U+8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3H6n1bRtroYuBNg--.63353S2;
	Fri, 11 Dec 2026 11:28:54 +0800 (CST)
From: liujinlong176@163.com
To: Enze Li <enze.li@linux.dev>
Cc: SeongJae Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 11:28:53 +0800
Message-Id: <20261211032853.2078847-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
References: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H6n1bRtroYuBNg--.63353S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUYHqcDUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xY6TWsbbfYLvAAA3a
X-Stat-Signature: ahpy1ez8acdos5q6ktp4qjiocongygog
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5BA00100004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796959741-873552
X-HE-Meta: U2FsdGVkX18rCllwtGw+8CB+k1Qf0V2WT1eRl6pO30IdW+LoUP84cyzdx5Gy7FCEpn2o8YnB5WCHGNReiZ8qt5rsfBfGQ4kU25/53Q4nj3RO5oTUZsrtMC/BkQhwGOY0Nwd2QiHpaGwe50q3+1xzAR2NI+UEoSgkmj461ooAuH1GWhFkluEifoydexPQWquuJnPxdCbpGXsZxUFt8E5jXcRhR65KXXKD0yfz69dqML8nQjGsccOxk3owVQxkiJodEbu+ouI+CRjbxkGb+kwuI2Vo71thke/FtchFkmU/wbSwBmxof/4sAHf+/OKXfM7G+T69YmXfpf8xiqx9svsfpDO/G9587ymHL3GBPWidFF77QSA51W4wJ6DZdpxpSLGMKwA6GTR9Tzu5aVY89tTa9YBy+3F1rgXtagsWg6FsSVD/rSVSufKwTU+DXvpiIDXHt58aJqqjZqdF1IZcgsXWYm6Jn1dD1v0B9oJl8bhq6W1G7ebpCkzIqZZ71++hCJhxkCfZ2zxwwpLldG2XadqZXm5ZcwKt28Gfzosbc94CDpRdbJetuJeYJVRwwY5L524FA8I1y/F85SKDZWUGDkLqEuhbfOZ7nnGo2BMB1aVzSdzbWP1QZ2aMHvyYK3vefs0lEwW/m/ozA6PbikJBD9zkQn6xw3XN36ZcxgLBZeWMg27U8NDdHmogN6DOOFyoLtGmj/TQjPZiNgK9CC7LlsmwwbU2+V77BqSDrCuwrLM9KDIIBzIxELEnbUw3TYVou8N0VsYdDKE7QTC7G4t9ihUCpbTB7Jv1IO+0sgfsai/3jkzhdDW+SaHMkxRLhmCCwFSRN/MzU3fDbWnyg/ttl7PBhMpweGcYvIW8q7m70/G367C6fAVywXzp/SCb2ohOwnI6aDYh6zU5byQlqSoa5dNZ3NA1pQb4tDIejQu0nUjN0MQXF5Gieb4819vMz4nZs58h/fXmKybcPYAD9wt7dB3
 9k03WK43
 VfWBZWiL9/zdQWCn8B/0CEzu+GR35p/0/VdfWJslx8go8rXFfm/WVgp6v5oqgba8pgJ1FIMWwRGBdMdUvNieA4iCphLI63dEQEpOVTYdRAWwUfP5pipBP7CHyZSmIq4AixBicQAbsWn9cDAu8qBH3pbl5zFTFqW3Xya6MOMg8SMR5h0bGbu7SHaiIO/z9OfhpaECbcj3WK8KmrI9lskQYcf904+gy5jZU+HJr9WrbNLXQN/zPKanWoDfsopzJXxKJX1H96nPJdi1FehcR3pY0GrzCF413rm19M0pnIuoM0vUMo+rDwYz0SDvTkMyEHVUwmXNpg87qcUn11X+1uiK3mgK7t6GtetI/LbXB3CMRs5SgQuiyrtac8+ak9E5OYcZZuRtRMJvlhQAKjxys7H1l1F0N51NDQJTfUl1vtggF4Zssm6/steoedc5jJCmigioOe94fhNdsR61O8IjOXWsundgLTj/b7KrDh6sCjkIU0/XsfWU3JNyJgVd8YyGNfUZaw8wrGhng9mBps2pwpYUFC0lQbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

Thanks.  I rebased the series on the latest mm-new and reposted it as v3,
with the fixes split into one patch per overflow:

https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/

The region merge fix now follows the damon_for_each_probe() loop.

Thanks,
liujinlong


