Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B364A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:27 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A81D16B05BC; Thu, 17 Dec 2026 08:33:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A58E26B05BD; Thu, 17 Dec 2026 08:33:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 996886B05BE; Thu, 17 Dec 2026 08:33:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 793496B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:33:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 10B60401A6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:33:26 +0000 (UTC)
X-FDA: 85553566812.30.65A49B5
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf08.hostedemail.com (Postfix) with ESMTP id B03D416001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:33:22 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514404;
	b=haHQ4Q1QFj1qemSYmkxg/tB/DmzPfHY6thEza8MmpRzXIqhNQ9ui/3ljDmnaCHSOYcZvAc
	1KHwXwgBdUOjczgVdxP74T6MmsN+k4f1KfcP4PVd+5DHmZkanXBzzLuvMCPN8iM8wQ64FT
	7e2nkxnB+qBWzF2y7SO90pHrAs9l5Wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cbu+QkvFOBDnxOZNcM6yCWFjnO0upz6pvJjE7WHzp7I=;
	b=1GxF98+1RhA2PupR9eaO5ZEyeCPMlXpbxLGXp2sHNX0K8XatTefmYDj8dQbTwMfYUTuC43
	Mz5OsdR7K+0OP0yOV0ODwDoVrZ9aQm3j2B+6+M9/CohnzGIa9QwuESUujh9AeKoQVDtPMr
	5uJ1I8oz392iegyjCX8qvj3dUEetcwM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 6506aeacfa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a65e18f5-48ad-4c48-96e3-69bad4bf9705,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:a65e18f5-48ad-4c48-96e3-69bad4bf9705,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:f90f9a8450d06d78ca7c6b42b90077a4,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:7,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6506aeacfa1e11f19a56ed5b684f684d-20261217
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 2034042531; Thu, 17 Dec 2026 21:33:07 +0800
Message-ID: <4f8eb47e-e019-49aa-a707-f5954dc86481@kylinos.cn>
Date: Thu, 17 Dec 2026 21:33:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: SJ Park <sj@kernel.org>, Enze Li <lienze@kylinos.cn>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261215145821.84722-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261215145821.84722-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B03D416001B
X-Stat-Signature: bezh5f7cw1xjr89cwi4nfbd885ujx5ru
X-Rspam-User:
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797514402-643244
X-HE-Meta: U2FsdGVkX1/URd8yPd/3Pzqtr5VGxHP+WRdeJdk0gBqCUATuGFufYD1WnHyBiaEQ/XzstC8fzBWFvIA8HNP6wdblT+86U7cbg5LTC6jO/wnVYmsftge42pxXO4+h3vM9pIpuR74A0DNHOw91DoNaAs3xdtE6E/eaqOQlihIam++Lqh/r6uIfEP/+p93llM4ySXTxY+EmqXX7JBqU0Yj04jDuJnpR3mS79PRnznPXlNzkRz3zS9dDQ5T8SDMZSpvPMqMNgIoZ0xQ4Zj1UxR87h0VEGA7dLAp+S9/loqejRbofVnG6Dvo1aqPzm/LIlS6HtcPdHhjmlaqBlzITanaKSCpMI+duY364nE2UJRPOM7R3cOWq8O6LhtfzIdsFm2AE7c5xQal3vCKA7gYBAQdX8VwFh7XsUo8CSoDRfI1IAy4CRCfptXZXLcrB15x9TdTJkO9F6TVmyjpCh7MaVV6aOFBk+V9JmxzWC3TcVBQlN8u3oKepUYy469+iLrQllDWUUruY/L3n1G7DqpSIaWHz/wjDyFGKaQFL/zHQLN9ME953KuXy5xpf9p/PCTFlznciUB/XMq7Zc88CUTkYgQ9pwXNEfYi8kQUbVBzrU6b8QARhtoRpuwDUICW1Rxchp7/nIIvkcobmnktxgrDItnsLIY54H9blvyA9cG8yyR/REAbSPY425jVCkocMcWAu6VcIQLz5eAqdtle6gtfa6gz0uCXP8KGtW1gsMDkt3wqIyJCUp6wW8WINsKTB7eosXPuKnEsD+NZYM4ZyVOF+iVMKIcJzxj2RuknYY+a/bkOBSaWksgznbMwGdsveOSQuUbhEIUIAfVb3nA0UYO8pMlto+G+osX9yROg5hu4iuer9begBSBONzD1LG4ATRgPNduJH1a2nIqd1t+eZr4nvxrXoYPhABicC8BUwhopCQZC4UatoI3JcuxUwk2/sHCQpt8jVmefKpVCIfMNvKQrqCXx
 xyHlvlv4
 7vckKEALa1wlPC87jgnt61BMuKzj6ddf3Q7Ag0V4HPyM343ewMTZC/WVvYU28Ec0PtDjeq+9Bxvep7BssBZIrKvXdKi82FDxjrAwaFF2n6i89vD0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Tue, Dec 15 2026 at 6:58:20 AM -0800, SJ Park wrote:
> On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> Why move the code?  It seems an unnecessary big change to me.  Can't we just
> skip instead of failing for any drgn execution failures?

It's a long story.  My initial local version did what you suggest:
used the status return value to signal the ksft_skip, and stopped the
kdamonds at the call site, like this,

8<------------------------------------------------------
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -11,7 +11,7 @@ def dump_damon_status_dict(pid):
     try:
         subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
     except:
-        return None, 'drgn not found'
+        return _damon_sysfs.ksft_skip, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -238,6 +238,11 @@ def assert_ctxs_committed(kdamonds):
                 exit(1)

     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
+    if status == _damon_sysfs.ksft_skip:
+        print(err)
+        kdamonds.stop()
+        exit(status)
+
     if err is not None:
         print(err)
         kdamonds.stop()
------------------------------------------------------>8

There's also an almost identical block in sysfs_no_op_commit_break.py.
So I factored that block out so both could use it, and put it in
_damon_sysfs.py, like this,

8<------------------------------------------------------
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -19,6 +19,14 @@ if not os.path.exists(sysfs_root):
     print('Seems DAMON disabled?')
     exit(ksft_skip)

+def drgn_available():
+    try:
+        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
+    except:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(ksft_skip)
+
 def write_file(path, string):
     "Returns error string if failed, or None otherwise"
     string = '%s' % string

--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs

 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -237,6 +233,8 @@ def assert_ctxs_committed(kdamonds):
                 kdamonds.stop()
                 exit(1)

+    _damon_sysfs.drgn_available()
+
     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
     if err is not None:
         print(err)
------------------------------------------------------>8

But, there's still a problem you see.  drgn_available() can't stop the
kdamonds, so I had to call kdamonds.stop() outside it anyway.  That's
how the patch ended up the way I sent it.

So if we exit(_damon_sysfs.ksft_skip) on any drgn execution failure,
the kdamonds.stop() has to happen inside dump_damon_status_dict(),
which feels a bit out of its scope.  I'm okay with either way, though
-- happy to go with yours.

Thanks,
Enze

