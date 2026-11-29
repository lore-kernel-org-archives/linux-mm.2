Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AB99606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7AAFxd
Received: by kanga.kvack.org (Postfix)
	id F25E56B05BE; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB2D16B05BF; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEF646B05C0; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF6BF6B05BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 069D81408D0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:29 +0000 (UTC)
X-FDA: 85489107858.30.F0A848D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6296E40008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sh7AAFxd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979667;
	b=5Okjjksba4tQiwG8Ix2yzxnTSHYJgl5vYnihXo316m20OvnYT+2ffpCKwKTohljRp7kVID
	UqXN5yJMP9dN+22RUNRyf63H5Cx9czIFft9G1RCFztaCPXfMY26Ct/VXsKWyx55fa8DcAn
	SCoaWPuDC0vVgrC9+IhWr4a8+sKziM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	b=Kx3iVgOMEcN0qnw5q4jsK7VjgM9ryGDQ/H5gfCBraWWxAOlP+UsAGnWc/L8sCMgVzGuEhR
	TQudBR7rOWta6VbLps8f2k5vbqUkxgTVuO4+BQhuVgIpaysAiQdO/IV0/r/7p+O2A8K9fk
	QXlyrpm1vEEIjNHpL+U45lYdUklvXuA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sh7AAFxd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B612944204;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF171F0089B;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979666;
	bh=qUZ1Sh0+x+PxUSd04DpLnU3Boe55h78UdXb2EcapTys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh7AAFxdNjDgjxar0h97X7KYRvuvhCITq8vonfdTExqYMf4G/281t3XvSJLpsz6uS
	 /rmx0Q+jFej4bckDv37brPpPe2WJogGsfKDB/1OWStXFtlGTj8cTk0+PgwjNKPXnpe
	 gzQMJfW2iTPAS5kMUstcldPgTyjTlkwBSUtfQ2ONFnoOn0Q1VdexjQrQjGmD5NhIbH
	 3zCIH29w5CqGwlmJZb/z/XmyMwVNUt1mF+iguYCNSri0jHQ5ZWiAgLRZDcZbgQowlD
	 yxmQUu/w7WlU4lVkRlOKCI+HOWOog2IitouPFC/ZNAntrGU82PjH3tLqiA785pI3PP
	 CmeN8866W/pRw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 5/7] selftests/damon/damos_apply_interval: remove unused variables
Date: Sun, 29 Nov 2026 11:14:13 -0800
Message-ID: <20261129191416.92575-6-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 6296E40008
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tsfz8fmwetdp6w6hxo1bgzohbfbkjiwk
X-HE-Tag: 1795979667-559467
X-HE-Meta: U2FsdGVkX18nNT8yt8GTNwAQR2eL3DNSMfH5qDRWnLak/2eNXfWFb8AziQHBjVpEmdre9qSUvDa9dY2rWcP4miOgX0XNTpoBUSFDqPBkREZ0cU+XImrtMtPXZo1Xrl8atKNy/DDs3mGEX5weZ1YQ2o27ga6grH+P+V9j/WurgJvV4C65rWuQH5xFH4883DLVAwe5a5l7iDLuwes1DvIO400RqfBBHTBZPioSqEtYKu7nWyamwbRkF1xeM01c5O4ZrqLA30uBsd5jza77H6pzLZAO2EipD5Rpt/ffRrzT5jiHsCxNGhltY5gOvbxtoWIWqZ9FfivcaNOqW+eWCbsP6SAcR3G9kKFYENmNATvNIc1Al4Ti0+ur7f7qtOd3i8OwI9NYCHPjAo5YtuffAu2/kCbFtcJ3pKI4b/+nPYGbayLvI6PH516GsVeQm7EaFO2q8p+94lkZdyGNknYeZAIjRkKGOsNuZScGmCLFe0IZFs3U/rcKHA/Wd4HHoGewFwMoSgtwFUpxHJ9v8XwOBpS/6MEblsdgMFGmzE9fAfvcnjNm0dQM4KxQ3IMln5G5VQ7zIRcajVVc1fzXJd/x/hKpIkDUIpLCJj9tqwpwt361Brh2XxbrCnKrg3M8QGuGhI5UVvAbR4gB+2pWC9DVIuGGPFCBIj4zrannZnK/5JcUD6awRa9x0kck+SYtmIjiVmwlDD3kq+u8HseuWvOYqLulMvY/bq9vfOM5r7EcXLVuHvd6WGE06R7vCWcx6Y1+fJvm1HeFQ+1Un4cEfiIti3yCj8+5hMwndUCPeJRg10n6tHgmzQUHMDjLTYEW6Jzl7smLggR1b18ir6QIKxpfDhg+p0ROXwJHH6QVNdxzFKfW48l5Fk6coMnhKBtpFN2ucRpBtCY1wJCTXGZ8XFQAoDMP8qNF/CI82WgSoz0BC1fBLCf2MR2+imqLAgh0xFBxQMw+kBuJDt7uTUOgzXkPxhc
 4Nta8+yf
 ZxXiouJTpSccfqzzeBd74maW4RFNZ94RlG5Mg4GCreGpeYCWM7dyQ+GFle3nTTi7CMGzuxAH8BKQCw9y09rnzuAsqRNeJfxKB4TKDe9mjoY7CebYXb0w31FT3og3xSebVFxrLtCoxmZ8iuHZzwMrGnw1oUS07SSPQyGWmin0efbiHXjU+BlaKXpkW2kGHBp7huDlZwAHo35F95sfAkFJkGa6TnVg1ZBS/6WzUXUiYY9Vv1yk9r2j4Rr/FJ1eIpKpils0XIGkxCTW0kn4bm4xxFpBVObcP6AN+gaadzDmEXDOdjVEhuGYAcVAsQNsoNjzKrirQl/eOZW8+RrcP/u/m06wHdlN5fBkJZ/4gip02OS16vmWM1Bz1FYbymZw59501TX0ZK+tC0f958eF5vb8Gn7asVt75he0LZyZGU993bCP3RlHXEUtGz3fQY5OT2T6fBs1bXaCzukT8qTkKKfPKPMU0pQwpqBZm6A8LThyRbgPrgADAXcrNi2zjOuCpB1O0pqsO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wss_collected and nr_quota_exceeds in damos_apply_interval.py are
assigned to but never used.  Remove.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0bf7768b2006..0ad110be0fb9 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -42,8 +42,6 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
-    wss_collected = []
-    nr_quota_exceeds = 0
     while proc.poll() == None:
         time.sleep(0.1)
         err = kdamonds.kdamonds[0].update_schemes_stats()
-- 
2.47.3

