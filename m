Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D172606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hu8Xpnrj
Received: by kanga.kvack.org (Postfix)
	id 061D36B05B8; Sun, 29 Nov 2026 13:24:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 013136B05B9; Sun, 29 Nov 2026 13:24:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E92C66B05BA; Sun, 29 Nov 2026 13:24:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BA9886B05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:24:57 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 37C85A08BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:24:57 +0000 (UTC)
X-FDA: 85488983034.25.012A7AB
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0A4B4120005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:24:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=hu8Xpnrj;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976695;
	b=fiuCTrCKJfXDd1wnbgH6Qv8w9zUKdLqJEOOS0R7pWduvHESUVMWey4dzOr7R1zcwgYpmyl
	CkfWC5ZuzLLayAJutDr0KoN60jO0Wqo+p6NK32JKNPwDlmDKUuoVmRrWwBJuCBzuj+M+qy
	gu3SBBsKaGGdFG84BJlvEks+uyh7y/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HjIx34s/1l6Bawf4jJWnXsLjZAGbPI2kYNq9L4BPx5w=;
	b=YzvARl2kIuVZ5ZAyxMoEe93cvOPxuYhY4bhXs1HLJA+pyYN6OEAJXckqkhhCLdixvWVmtN
	rQuET4WvT4ro6m3ofpeWBrVXrBubXPEP/EHngqIyNnJ5FBotE4WpmnbnFpC6FjQ4/cXe4g
	YtBkKWsFcVWQxbYm4G1ZU+KIrFBOn34=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=hu8Xpnrj;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976695; x=1827512695;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HjIx34s/1l6Bawf4jJWnXsLjZAGbPI2kYNq9L4BPx5w=;
  b=hu8XpnrjP9/WZ69dLI9Up1GKvSsr3Nc2YUrFa0DNUaxdkr79Xx+xHrJW
   Is8eWBhj36fzD+A7zaHKE+L7M8rD/6i3hz/0UDa2GPLSD0tkM/D8sJVyp
   +9uE6KGmO3g1s0oZDH/IC2iz3JEq3Wep7A1heQ1IkwzCj27sfKkEq6ENQ
   FSMQGveeLGGwQmKTNbIR4CM+Sbf2h7uuoz7Dhca+wy85b/gKm9mzoa/uB
   XE0ygittfnLDScOFJArvVh2OgkkhkPkTQD8zPss80PRkld6Xejcc0jIp+
   Aq2pok1Bs2bXmQYt51wxbdxxVi8LVkoxHMnepmzkgIpQXFpNz8ONwzHo1
   w==;
X-CSE-ConnectionGUID: PlO1X1amSEaWfBTHdMey3w==
X-CSE-MsgGUID: B8MsLoJ4Rf2LkOZiw4A4aA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35393332"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:24:53 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:18736]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id b12b91ad-4201-404d-bca8-a5d6e3ef04b6; Sun, 29 Nov 2026 18:24:53 +0000 (UTC)
X-Farcaster-Flow-ID: b12b91ad-4201-404d-bca8-a5d6e3ef04b6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:24:53 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:24:49 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v2 05/23] nitro_enclaves: Ignore the reply of a failed slot info command
Date: Sun, 29 Nov 2026 18:21:34 +0000
Message-ID: <cef0e7a11728cc1b1493aafee9d734c79e397e59.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 0A4B4120005
X-Stat-Signature: 59rs5cqf7nj5gh9h9f6bezff13itrxs5
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795976694-392069
X-HE-Meta: U2FsdGVkX1+ywkfoNAR/pOhBO4h7rY9McSjlZ2goBG3K9aImLu+YPB4UJgflkIrlwTEbmqYXlZ5rAogKj09GkQCO7RIavEXcP4OURHqgQRmGNBnVJHq3cppRC/l3W5rMplFnekfT2oLMEhuurFFtcRRB3yXby0ggR0EOoaEjMTr1vav27HsDXSijhoan3LzVLAZpqfkglkdUb1Pk/pzmF2XU+6xeX9XsusM0N8gijOGs6Q3uaiBPepUh1gb+TWMzUiMqHvnY3s3+6DKwM86Ts/s6Wkj5sh01OOzq9irtvYxtyp4cWzBL6yiuEO6MqEfGwKNErfk6HsmHGcbYzfwvXNbAvCHwINVtfAAXSPoxB9eLsMyLlO83pRMMFvyu4fM2o8jMyKRguBSZXWkJ9LmN5ubn8r8/9xqrlnclx6iPmoExVN523lf22tdi5LXR8pJft7e8kgXs3D8gWM7HlGkXe98Tqig4CCxVZnEzsyBsCGuyXZgJ6PTgv1qcfYM2BtewwPOtEm1QVqbauzl/a2YXQtr8zNdwz5UtcL49799N5zkOigg7t9KmXaDmFowh/GOWohpT/7E+FyxLgdzs8Kvm3AQgE9d5JDSEVV/Ls/tZUcxtMuieoOQnxasBivTSxCZP49RHJD0gT5Q8Jo6tV18rw55banr/4zxS4PA/5o8CpAM0NGDVBS9zqAMFpsn9EiWgEVVEM501PgCVJPpe6eXrNINrVDdtcXg/S7qOActluBDS3+sxMljmlRRm7up8hZ2yyJUvNfEMGhNami619lCvj8ktOhowRKBq2ZO+uAjkfctORqOHbxeDRO+7cZRzw2O0H1vlN1hZTrYea3G7rXzr1W8qLTAOQ0MLvnlcEH7mMLkeVNS5vm27YksTD5KiSe8pT+r9/fPftEI60NaYFgU2+i3C6V8FuVSN8fDbMqmVuwTf8XqIfHVwrZ8lQynND5N7xOmqYJeHbuJfLQCMnh2
 sJQQwjvr
 M0L4fKXbYYrSp3OZPY2seYeFAEJmHLhQC8YhFxl+tCkQLCR1xCX2ZtzSLnNYqKvqWLO/GSGcUC71xDB+FFSaMBK7vA3pe/GwOqC0b/mQO8tNpf76hZyqQlNKObSExqJ+D3VLhLkoaxFSA2GF431bnO/607VAb7HHgPWUzNjEpSFNo6nQMBBds4FHkc9cIc8iztjKVuuZX0CVZbJULFjNngbzGDUrWwj36qQIJW6MwrCrKt8aeq00IQrcuRT4fCRDiOFMbKSOo6Uwe3p3FTkeV4yAPqnwoWZ565QqvJjXsxfcDDL8eyuW+u0ppjf6t58jjF3jVOS/PFu/6D9SNLB5FFM0eukZJdaNBUWcH1HDNS9cIEYi4H+AffDN5PWZyv5lRgBorffUZY1XGkoeJBn2/8mOtx1yD541cLAapDkX5w1cX0zna/XpwoWTqEdNqLy08NgqsMc7m7tTYc9h27ZZ5ojC37YxVoePharoQYJCV5CVqUzzlLLsa3HfSwd9q83s92LM2hdV4CVn1lzfooj7vKlMNwow+F5gRpI/UitVbJ5EH+VxRNgu5vKisOnGGcgQ12QooRxxFnI+X9+IWOCnfpUWXOs8/v4SALA3HiiqLNn39gGEBz85l/SGuOdxGpxolVkWjw4KgCfmcbu4WPwhqxs0ElsHbgBizoiR2L34pvMOn9qHW2nvEmksFGyTtaMkg4X+5F2RhMa9dJs8NnMU2WitrNlPWMDbDJ232VymUL8ZjpBlUtj1I++OObzEDkv0buEHBhAH+SY6IYrBGie8ZNyJDCek7waHrU4SwwnWmPiNb4zhgb/iXGoJWU6+zOuCflhwESkVk1dtKhdnMh2wHrfUWeMTCREJFsrVnGQx7b5S1GXbC7OnRL5fXn7JgwJF0D232GIIPtwVNQPEnbMEFqOTTvzLlhJYc2o5EuRxyjNFqJO2K34p0JYng04abbEKvXAFn3iNvNWhcG5w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the nitro_enclaves device fails a SLOT_INFO command,
ne_event_work_handler() logs the failure and still compares the
enclave's state against the reply, which then holds zero or the reply
for the previous enclave. Zero is NE_STATE_INIT, so a running enclave is
recorded as not started: its owner is woken for a state change that did
not happen, and NE_ADD_VCPU, NE_SET_USER_MEMORY_REGION and
NE_START_ENCLAVE become callable on it again.

Skip the enclave when SLOT_INFO fails, so that it stays in
NE_STATE_RUNNING and a later event can examine it.

Fixes: e5d616d8bb50 ("nitro_enclaves: Handle out-of-band PCI device events")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 3e1455d505269..c37777bb95b49 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -243,9 +243,12 @@ static void ne_event_work_handler(struct work_struct *work)
 		rc = ne_do_request(pdev, SLOT_INFO,
 				   &slot_info_req, sizeof(slot_info_req),
 				   &cmd_reply, sizeof(cmd_reply));
-		if (rc < 0)
+		if (rc < 0) {
 			dev_err(&pdev->dev, "Error in slot info [rc=%d]\n", rc);
 
+			goto unlock;
+		}
+
 		/* Notify enclave process that the enclave state changed. */
 		if (ne_enclave->state != cmd_reply.state) {
 			ne_enclave->state = cmd_reply.state;
-- 
2.47.1


