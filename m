Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B38B0606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbO2Raoa
Received: by kanga.kvack.org (Postfix)
	id 460C16B00EF; Sun, 27 Dec 2026 14:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 410926B05B0; Sun, 27 Dec 2026 14:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FF1E6B05B2; Sun, 27 Dec 2026 14:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA1376B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:59:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2384780543
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:59:46 +0000 (UTC)
X-FDA: 85590828372.11.F4E0899
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf10.hostedemail.com (Postfix) with ESMTP id 204D4C001C
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:59:43 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EbO2Raoa;
	spf=pass (imf10.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798401584;
	b=u+1JSOx6mIcdiXOkaxy09CMh1dJPKTxdgMUzPtYSbuc13Admzu4d5Woeb9a0YjrGLPaieO
	LyoPooGPULJgd15OCx7o5Bq/CrEiXEq7PKPPAwDd/EvxkXTaHQd9qWrKKYTU4O036q/AJ3
	8Vcgq5lWjOW7ixQ5hgnOhreMrCJcBXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798401584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
	b=LoveBAbGWq68iAaHdn0nLGX6s7RclpV49g1dfs6+HeiLdw+zDckUKuYRqhC3nXmavU2KFB
	jzjikhWmCb5giv6z9EF4foG0zmnRN3i1ZAV2znqinCpUotifErYvh9JMaByi9Z3+U2n/d0
	L3puU/3NspNkGJHQ2AGOhS6PnNPYDek=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EbO2Raoa;
	spf=pass (imf10.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso42650455e9.3
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798401582; x=1799006382; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
        b=EbO2RaoaEq1/H+LojO3QnGDey6SDmXoFdwVJxRMd4IYWF2rtqz+Uy3FIWMOD8PJ8ay
         M/Xq1t3xLOsz7hBVUSLYtyhb+leWoKZAieutESSbXQC2IuG4CxtrEFoV4cOrI/0m17j1
         dcpg1SM3vV/pm0YQ8viQ531Epjh9XrXr8+5PZ3w4URx0ynocH/FEGQvvTChV0Sld6Tj8
         WWMAocWgrCd7siX+gSTodZT6Xqsu1ZH8RPYNaajqTTYt0wk8c5LDtIz0GX0UTzNR0YXi
         E5JC9KsyIUmiRip6XQmNTmOhFy7aFG6YtFxjas6N2QUa6WuwRVeqxVE2PUDvJ4TgAYVw
         I1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798401582; x=1799006382;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SjTKZxmrsN2SA2bZylMJBBVKLKq7j4enpHkzvouI48A=;
        b=om+D9EFgr0am/cjxJxw5+S5cIIvPgxeBGL3t6Iq2M/v/30M+hoAXaihWYkMHZaRJ2/
         CFLRczyYD1s2jDvbIPCi6zhhgIz3kfjnmN4gseKpQw14fYq7Dt6bQyhUXhu7tbLAtbQq
         oa7AwBVUSRrynxsWyEkW+7hQOYuFpOgUnA23PFQrKMEWulZAegkpI8gv/kNjdbOLvjNX
         6LnbC9xMfj2bsIJrtT5eSymgEGeDNHEDbinHWvz92MeKyFBqrrFwprW0fWrRX0AObXW1
         2w7z5g2ggUBn0tVhqbfjJQqfqY+NLTvmUoQeqMCiKsXuqeQq3N9gtcox7aoMTf+PZuQd
         tWhg==
X-Forwarded-Encrypted: i=1; AL+hErFjIaEER0K8Uv0lgIfBrb9E+jvqd3FiCqnoIsPYJ4IaHFzooxhrfuAiQwTFcT25jPI0FSy7znvvPQ==@kvack.org
X-Gm-Message-State: AB4q+uHp2f+oBcxqgXDE+N0fkwNhaNlcbFmZSFihsC7G0IO+kwoNxteE
	/s24GYssqCrGSo9yuTwIwSd8eAJStnXGBdbh5o8wMpw1TFPpmS6LVj0C
X-Gm-Gg: AZFdTZf8Yyxs/HLDH3vjh0cuHwRuzCPRj0o56QJhTSBDDTpwdNErn5y0yC8DUhKW019
	OPE4i8yBCwiNmPMQwZZyFuSpmfFs/0cg2n004gwXxrcThQ7EqCzdogE0/p0eW98yZJOlwVwEKkw
	SarG0lgZugHwGKShQ346KMpj8mrvLnVdmlZ0ny7Go3q0zYgL++H4WIg3Y6NTMRq5i6dR3kvgLbx
	vIE8ZYoF/5AEybt23vBxozIyejtdIjMByyDVscqE0zTSwZ8OM/gweqM/c92GCxaSYEvVYGEL/hr
	gIrCqtEQ0fUReinVRcX+HJL+7wsxUAzGjKoTsA9SQVofXMiOHOOOR4GyWAIw+U3QFADh+Nkdznd
	11kM3uxjJBESu7oN8yF9VMSp60VOFTfhqKgvIiF172nuhsrqb3c5GJ8KSQ2BPuonSx1mEbCbgGf
	C+EJwcGYzgUHFzL5q6weKXJW30xIFbPz81+ZKweT1IlE3sW0wNNMQqj6roqpPjZiLmRpIAOysxS
	ZOuUnAZ+Lu/EA9j3OjtAEiey6YHRtVCpVehNeUjW6BOggYJhk0b6eOTlIO0CmskIA9oJKy1L2zA
	ZwHuy4HrRzt8RXsFFVgBkadBvzWGh/QIDfS4cbFgpURVQ1utgMYr5rOflGANIkHEuA==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr297806145e9.23.1798401582476;
        Sun, 27 Dec 2026 11:59:42 -0800 (PST)
Received: from [192.168.1.252] ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm57028667f8f.40.2026.12.27.11.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:59:41 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Date: Sun, 27 Dec 2026 19:59:33 +0000
Subject: [PATCH] selftests/damon: install _common.py
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-selftests-common-py-v1-1-a2bf148ec641@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTtgBmzRq4iLmvzREZuUTBSl9
 O5GXX6L9xYyFIXRoVuo4KmmOTW4TUf+OqYLWEMzyVZ6JzKw4R4rrBr7PE058fzm4CD9EOK4Dzt
 q5VwQ9fW7Hk9/2+N8g6/fFa3rBxm2Vct3AAAA
X-Change-ID: 20261227-selftests-common-py-d1e267dfa9d5
To: SJ Park <sj@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, 
 Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798401579; l=1104;
 i=bxrrosbusiness@gmail.com; s=20261208; h=from:subject:message-id;
 bh=fRrv+JVLHSzzlCYqzvfivfgWdJFBNF+OhrlHRgRcZpo=;
 b=lOGo7VaZtb50ZQyKmYFUsuTX/87i+Jdhnp4iyros1hrxN9XGu89vE5oO8idhUuuWuguL97+5b
 35zAfagV8SuBd3oF+s9G5vkfzo8zgzjhARXVgZ8K3HR9eGqOdRxGTxz
X-Developer-Key: i=bxrrosbusiness@gmail.com; a=ed25519;
 pk=KM1QkBkYvA3nQnry8mB1NdkNa6LYq1rcCFck9zuD41M=
X-Rspam-User:
X-Rspamd-Queue-Id: 204D4C001C
X-Rspamd-Server: rspam03
X-Stat-Signature: drzd16tgstb1yt4rprwhiqtgw8mbwkf7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798401583-623644
X-HE-Meta: U2FsdGVkX1+peM4ilPukLI0I7KYYoz+a9YQb9x6rUDs5fQN5mpiA/WsRlR8iTuUNePLaXUV1KlYcSUq3LgXDTxi+dMMPWezQqIlZ+ZqGRqe1Xs7qeFmUtzxJeFLRF3s+QOM94xl8daYTnJ5RWNYa+Aks4tv3mHxINCgYLWZFkpsYxynieE4SC6D4yR73HEXr94NuFu36eKASJVmkVF4g9hRb6WoDEPyH1arlIedo6WrCYoA/4NTCWsUYz4YKQ0HlyDcXDlmbyxNX0TOTTeta+BD+JvOsJtHBbVqxcjU5pGxUdn8UMKP7SiBmyB58eYxvWME1KnK8d0hP4t9zPqiR1R+mBwW2lOq/pPKv/IrtU9iSPzKsG+W4TQAXo36miwnZ1udWQVmXpIpyzLcAArMoWTxbkpvFCxOJNGsjfSDKyS6tS3QCN24jYUGdiZ/rFC09s8KUTTe3oBFNfevi2fym6CbfM2tmJKyUN3Ni2tWUKRW+/DaNgW3Chx5UVdrGuOPdOfOGV3QKGTnldvpqdVvoVuY9wDAR3+Uimrs487kJzw6oWMreCTCXfiXD3GH40lCwBTcZ9e9otCwFWogqaIbqh+Sey3PRe44MHc4+hGbRPouzbXuZGKiTHuWrIINB/oNSa89p8aVm2rteHBzSlTuk6b107ww3ikW0lr0XubigBvFb7OuZrafbjDxsmIfplVKqFjx70hlfJ+GqLPVI/m2zpb0nlo5S/+ACKNbXiLqvazbsINKV4GutfuHXd8UgRY8t/bGCK/4TNXJb0+UD0GzLZ044iiyM4LarG28pwh5kEbnGmg0tWOnHbxGCWHhC2vZ8M+NGfuJunz0ldLEyYHjepQydHJuNGqCBX46gVboRQtG9ZZ4oOEbT+MKnndaPvSMfnSm9ocgUDG30ihwtZKrNhfLxszK3lBcKWA3pVD0sOC6JQRl6jk7zFsvwoOCDmqdNJni+BtIWSAsc3efXSO7
 yrXhxe0b
 qL25jGGg69AqADZBGrjitc+fv1DX/ZDUqqFn11Dsvywh/yKk2X32brx0HAdKrWIS0UpOYV1F4Z3ZOwCPdZ+NkC/QHuk1xeF4BinKViCbSulDzO9Bc4J0Oaftc9XGRowGeX9MvyUFjVrgTIp6/mHmv5UalwNPiJ+2/eFykuRWUocZSVqKQHhySnQ7MQcrQwNm+qw+EjqiN6uLhcrn6gKdGsvPn09b6PwqTDO3B4RVnS4PyQqvNr0xsNCWms6/45u72nlsPa3LYkU8Sq+SODHddUT975+aeZMcQMSLjBH9nwGlY9jG9tDg3kLO0aZe4rf2Hezz/MqbeD4smIexLdCzc/UP6s02KKl80BlM6oPTClWECGOuFfUKsDFttpM1NU18kAe2dM1htfj8nXYWHrFoPkiUCsvLbSb4DZwqcxM4tQhXoaiF4r1k07jpU2QmLuGB8N4JJLvqcx5X3XqCeTq8fYrtt8DSMF3GmlYJL4FGDnuCoaK8G2LD2UxjpqaiF41AgHZH96YOY4ujfHBkPh339+og51wnequ93rSGue8S6R8F0tZyOwnXF90sIkN/9r5hSRO3vuxXTXdLJLlogSCHWGSpxhNDz8WAwU/zquEWl4q/+tyDpZfn3gm7dT86HI6bRWA4LLxjMet38Sn6XuOGwIQCHbZkFzyObjrcx4hPG0hXHaN/3eET325I1vG7xmZL2zOLK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tests that use _common.py fail when those are installed, because _common.py
is not installed:

    ModuleNotFoundError: No module named '_common'

Add it to TEST_FILES.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
This is based on damon/hack, since _common.py is only there.
---
 tools/testing/selftests/damon/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/Makefile b/tools/testing/selftests/damon/Makefile
index ea16b5f5112b..3b4b30a68cd4 100644
--- a/tools/testing/selftests/damon/Makefile
+++ b/tools/testing/selftests/damon/Makefile
@@ -5,7 +5,7 @@ TEST_GEN_FILES += access_memory access_memory_even fault_memory
 
 TEST_FILES = _damon_sysfs.py
 TEST_FILES += drgn_dump_damon_status.py
-TEST_FILES += _common.sh
+TEST_FILES += _common.sh _common.py
 
 # functionality tests
 TEST_PROGS += sysfs.sh

---
base-commit: 568f275daf1d5f96dafed43d4c05e3d0790161dd
change-id: 20261227-selftests-common-py-d1e267dfa9d5

Best regards,
--  
Guilherme Pinto Barros <bxrrosbusiness@gmail.com>


