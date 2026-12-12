Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F067606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 12:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OmXg7HcY
Received: by kanga.kvack.org (Postfix)
	id 745F76B00EF; Sat, 12 Dec 2026 07:34:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F6356B05B1; Sat, 12 Dec 2026 07:34:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BE646B05B2; Sat, 12 Dec 2026 07:34:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 25AFF6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:34:00 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 60C23A0CCA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:34:00 +0000 (UTC)
X-FDA: 85535273040.08.8D97332
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	by imf22.hostedemail.com (Postfix) with ESMTP id 77887C0004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:33:57 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=OmXg7HcY;
	spf=pass (imf22.hostedemail.com: domain of 770722922@qq.com designates 162.62.57.49 as permitted sender) smtp.mailfrom=770722922@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797078838;
	b=a6X/42UgIWem0fqZyOewvwZDN9A2YAScyYPHH/0AMsfUERVASuxSSVxy2J+iW6jGinScpf
	NM9c3KlweReVEsZrbjIgmqwpAzRD3ZWbEtb7pZsoGyYbOkb2/5h5MhCkm5IWHnwfwQzOWZ
	fmiUY+7XEvxSxCwMrr7E4LphegZPYvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797078838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=KDo1uA7nP851sv1WkhYoJJgbUY6PnEVQ4vqdEeugKKA=;
	b=VFOSBJPORpOE36k4w/bu6G+8V/qA45Dx5GRaUKtIJJzjShmSg6pi7AJiQgd03qMigOPAXO
	4CxnNF8Zbr1CzvX6Co6wHqdLBvF8oWqt1X2xe+ppgZePNNMHKA61Hrh1OOJmHwXMNxq2pa
	BvldahHW7QIbVHtbTdGVgctrEcfbKnM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=OmXg7HcY;
	spf=pass (imf22.hostedemail.com: domain of 770722922@qq.com designates 162.62.57.49 as permitted sender) smtp.mailfrom=770722922@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797078829; bh=KDo1uA7nP851sv1WkhYoJJgbUY6PnEVQ4vqdEeugKKA=;
	h=From:To:Cc:Subject:Date;
	b=OmXg7HcYvUzUR3XjEravyMUmZSWrWcBXZI1eeQ1GOk+xVIVT3UUJ7UgnJqmTeuSIW
	 pSp+uZRdm5XVi3T3NkpNwKqb/WSTMpwnfXjC9GSPl0WqqXEfS6JnAVC7hsS8OnCT0/
	 ng6+yCdfHmeOuydpDNnS5ib+QIs72Vlpc1Zs9ZYk=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 86D10414; Sat, 12 Dec 2026 20:33:45 +0800
X-QQ-mid: xmsmtpt1797078825ta7154se7
Message-ID: <tencent_E874F7A75D5041984657770DD2E8D7B27A07@qq.com>
X-QQ-XMAILINFO: MevX574NPnbpZyOShoPOo+71y0UZw6BwyeTpn2QSkKCSIe3gdyoJNMbhyiB3TM
	 WJMm2rsMtpL+5C02bnImGVLa27MXPklEe10CGw9z/laiPtQ5TgPNYfUqAo4ZyzwmeaWpIUexT56K
	 YgAfv5CSpIfIYuoi50zt/XJpHmJX4gSLr38wtsdk0JCW77BgXK8IgLL7T6eOk/9mctXqgkjuKZKB
	 v9swQHwdrEiJGX6GSs+0fEEQPmuzoWhwEq+b3iIL7QIjNKNa06MxfD/4FdxuXTbmnwyyVk2SCzWH
	 kSPTFRAJB36e5kwDU4hD1wb+gF6mgkU2Ajru0NY8MuCzcVkJYlr8kCo4OdMeud3sJxKpKBguR2cO
	 zCRlBVSb8d53xy8DoevAvoMM8rrZ6oUE/+Tr6E3tuR054LBun3JIEzZzEhAA7WRHA9UolhgCylTH
	 csbcVkNTuiMA0oad6GFnOkxsF244Wf458EJgPlFFj31iIbO5FUua38dbRK20Y8cx52jKTNwu3bkW
	 9eH1VoKISAjezjx6vAzAmuh8XYXk/k28rXCDK4GIK22B+U3SEZP24iBmNUribD3JD8aAXLx0KHNq
	 r9qt2QlCwMO6FGLkBZ/+7vd+c5V8lFPw54H2sJBlwuU0a+7gqW3QiSjn+KZQgws0BAMUHhLfSocE
	 CIi6hCYmSx5R/fSdM07GWB0w8q2znERHweHDl4RkVYWGBasZZki/HwxVt41rJyKuIFcjejmlR8ep
	 TrYI8mBR19kR8VxL+QKojsB3fpFRPFC0TnLxqEm6xDAl4WToaXMIDMyY7Y6qzl7vl8awVz8JNHRJ
	 rJt/HaE3oFwjetShpQFDqW1djYxpyqby63+lG6yNzwTPgEwBSIK9vvw4G8z3AqYmhiC71o+TI0fg
	 TuDLk9fNUMRrAeQutygA9+05E3uyq/2X/Ge4UaC8PxNHP0RDhxleMPAkde5nGZbtAovXbx1V4Eha
	 eefHVe7grVZ/hX5dNKMHmRDD2o/qcCODWXgcVl2DohfztDviKNUU2Jmg2dhFl8uu52pD7iACkIox
	 K3C3r9UWI0ppcRDxz/Fdnu6gmLwHWynVNSpf5QNqOzZZVoc2WE8IRY9/SQTKZFDoO+8MsGbw==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: liushuai <770722922@qq.com>
To: vbabka@kernel.org,
	harry@kernel.org
Cc: linux-mm@kvack.org,
	akpm@linux-foundation.org,
	hao.li@linux.dev,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev
Subject: [PATCH] tools/mm: slabinfo: use qsort for alias reports
Date: Sat, 12 Dec 2026 20:33:43 +0800
X-OQ-MSGID: <20261212123343.37120-1-770722922@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 77887C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: j7e4tdcxynq3tbam8dm8j438s37de5d1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797078837-150643
X-HE-Meta: U2FsdGVkX19jk1Hd/MfVNt+ZLSnp0CTSmrq52LAwSbzMGDJ5Ecna0nF8auHCL/vvYHLr713e5QqhswNtPtZG71+2IaDJ5/Y/ahbdaYW5xkVZU6TPEgIhjWqkUL29Bj2ch/0WxB4hxcw829I198fKLCyjCt5CtaHyjlvRFiqFh7c1/0Icy+PucKAkvof0+Ytj2Z2rSqkBBBhOd+c/ICeZGI4ME1W7y6t8UDJOjnqlDNNDeLQgar+lnARRpUB1FkflquEjVgCqIeHC1Ngq0rexihV4Zp6mOsSywbxx7RuaXJ8PMgnmDiJ+vHtAo9/e0v9Txlb9syhBheXt9wr+Pi3xkVii3ZDq+FwN8LcR2lgedDDdQ6wABcEmiGsBNYzF4u56zs7dWKB+1aIBiEJEf67fPLJLzSMSmSenFYIXaWidv8KM+rHBLY1F9exwZV8webgPNSeTE5BkVsr8aziqJP07xnxGcYo703Ss6wqqrEzK5o+PR18L2gQ8o2QxLhpZ64WlDJOy9mVrFs45ysE1eW9vZIOIl8mgBLPcOF4AKkIWxjdvBdPWNYbH5fLK7/0ymBiRpsMRRPPyP8t7E2H+Q/WTdN8VJrNhIv7J19yVE85o3wLBZXMqEw6bjrGnRcRYxTMVvDG4zg05+qDAcVG1ioh1MGqmsikgLV5syB4q56/n1owpiLMzN121t6caK9+dzflkcODjj+Q27TvywKdhaoeq+IrJCVnuP5Hgx8HkK1lAb+p8RcC1CcqPgXYMJGavk2qvOIeno9cxWHllvsP4fu5si2czVCxv1Am8ypSJo6SvGr8veR058Qb6cWVxge7muKN8jm1Zonq0zIEf/LUKCfJjQC2EJHujYQIBuM2r7II9mJPtrQftYSAogL/esvjxvHmE4EnUJYzqpbNBLZzuDjTdPvScKdb7/38qYCAE/hRtdArQpVZmX4+IFxEk2gMf3TSTvgXa61X4B8cxkfpLDvY
 PEktOMwo
 SX5Bcuq6+xwEGKBJLVtpdPyuiDmkaS04kUc0Nh3qylIxo4DjoCHkQae7H8MRXtWFVZbylhJdXYrTIJppx2xe4wkVUm+l8/ukHbRaQeGL9PqLdIdz+rDgxwOXghTsLf4c91/MywA8YvH2UPkEJvFeIXsmnPLRO19eb69HTKX07u9xY7JQUiX0zRLZlWl1SHmkaWqEui+NsIApSntH65e6M7OvjDjXw+DraXnzSric3fJm6aImaMqTPDecvK9PcngHMzjWwdBzN3606b6hjMbFNM35oJfr1kVQefS4/gnae0t3tQZYTPD9Amj16dZMSy5Fz1p0y0WC5B7AplHDPQtldACD9jWvukHjiF7HX4mX9cdY5VT2fhYBtjXUqegKRX/t4I2r/FNSdJwWejCd16SKTaomNWorAOr9sDPlXm1ZTnmYbSPflQS+knOI8ltJsXRjC3RaPws6kwcOeZIKwD7BQbxUhiGEfDkfwRPxdanbojBl2x8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nested loops in sort_aliases() compare every pair of aliases,
including when the input is already sorted. Use qsort() on the
alias array before linking the entries to their slabs.

Keep the case-insensitive primary sort. Break ties between target
names by exact spelling so alias() can group each distinct target
on one line. Order aliases of the same target by name. Inverted
reports continue to sort by alias name alone.

Compared alias mappings and single-reference filtering with the
original for 0 through 500 entries at selected sizes, including
targets that differ only by case. A synthetic benchmark sorting
500 shuffled aliases 150 times used 9 ms of CPU time versus 49 ms
in the normal view, excluding sysfs reads and output.

OpenAI Codex assisted with identifying the issue, preparing the patch
and testing it.

Signed-off-by: liushuai <770722922@qq.com>
---
 tools/mm/slabinfo.c | 38 ++++++++++++++++----------------------
 1 file changed, 16 insertions(+), 22 deletions(-)

diff --git a/tools/mm/slabinfo.c b/tools/mm/slabinfo.c
index 48d1ee8b0..9407601c2 100644
--- a/tools/mm/slabinfo.c
+++ b/tools/mm/slabinfo.c
@@ -1108,29 +1108,23 @@ static void sort_slabs(void)
 	}
 }
 
-static void sort_aliases(void)
+static int compare_aliases(const void *left, const void *right)
 {
-	struct aliasinfo *a1,*a2;
-
-	for (a1 = aliasinfo; a1 < aliasinfo + aliases; a1++) {
-		for (a2 = a1 + 1; a2 < aliasinfo + aliases; a2++) {
-			char *n1, *n2;
-
-			n1 = a1->name;
-			n2 = a2->name;
-			if (show_alias && !show_inverted) {
-				n1 = a1->ref;
-				n2 = a2->ref;
-			}
-			if (strcasecmp(n1, n2) > 0) {
-				struct aliasinfo t;
-
-				memcpy(&t, a1, sizeof(struct aliasinfo));
-				memcpy(a1, a2, sizeof(struct aliasinfo));
-				memcpy(a2, &t, sizeof(struct aliasinfo));
-			}
-		}
+	const struct aliasinfo *a = left, *b = right;
+	int cmp;
+
+	if (!show_inverted) {
+		cmp = strcasecmp(a->ref, b->ref);
+		if (cmp)
+			return cmp;
+
+		/* alias() groups targets by exact name. */
+		cmp = strcmp(a->ref, b->ref);
+		if (cmp)
+			return cmp;
 	}
+
+	return strcasecmp(a->name, b->name);
 }
 
 static void link_slabs(void)
@@ -1156,7 +1150,7 @@ static void alias(void)
 	struct aliasinfo *a;
 	char *active = NULL;
 
-	sort_aliases();
+	qsort(aliasinfo, aliases, sizeof(*aliasinfo), compare_aliases);
 	link_slabs();
 
 	for(a = aliasinfo; a < aliasinfo + aliases; a++) {


