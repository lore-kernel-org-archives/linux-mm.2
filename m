Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37A8B606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=X+lN+Y9h
Received: by kanga.kvack.org (Postfix)
	id 1BA676B05C0; Sat, 12 Dec 2026 06:17:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16C886B05C1; Sat, 12 Dec 2026 06:17:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05A8A6B05C2; Sat, 12 Dec 2026 06:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CFDFE6B05C0
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:17:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CB5491A0B5C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:17:33 +0000 (UTC)
X-FDA: 85535080386.01.8287D4E
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf02.hostedemail.com (Postfix) with ESMTP id AEBF08000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:17:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=X+lN+Y9h;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074252;
	b=cX5beVXPjXSJ8WkKRbne/dvxEh/Eelshx93oLVvbaCVM5goW5TY5wt9066QVo+SLmnCtoV
	7klV3GQTXPTxZ1Hq1Dwlm4LDFW6QmRrasA8UA24TG/KaW9wrXuLJn3ctVA97yq3L7O3xhj
	VtBmHZ9x12a4+sBFu6G/NJ2fUrLF1ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HjIx34s/1l6Bawf4jJWnXsLjZAGbPI2kYNq9L4BPx5w=;
	b=FPFKqtXWZ7nTNcWJVm1UaHWEhNOVmY9Gf4rsxkghitMBWmAiGLEeqH1UrUUS54+fC0o1kL
	tBsmTiOkBWO460lmvg0wT0L6XCFEX4oW+/KsX+piuqZImxzZvkbP0zaDFnqlowqyZv1cmA
	ed9JZN+8ur29IYPQjSX9YxNVj0WJwrE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=X+lN+Y9h;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074251; x=1828610251;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HjIx34s/1l6Bawf4jJWnXsLjZAGbPI2kYNq9L4BPx5w=;
  b=X+lN+Y9hukWUsZUmRHRAA5dfbWU/Oc4q9fNP654tHKo6u+AFjdwE5WPO
   NKXpuldL4pQDeIX73yU3OXiRVxir6pU9oRipTxbpRXtMIGim26vq6D01E
   I3Ju7lDExgdHa+HZbfzEuQ6CUfnBctLZirOIgDpa7DGTv0Jhq+iVPjNYa
   PbrJN7eU+9SeEpXtTNkPreWFn/ABGarmKpT8jUfUaMUeAfZ/srT0FVtEd
   68kKwW1Q9/i0RRovJxpRsyi36yYecC57CL7aL3/nBJ6KcEi5RS/sd9eUn
   o7i+oUw7HaHkkHVZUxUIYrmnJjTXQ1sLfGXFvkUaxK8FcEgZdqpdICSPy
   A==;
X-CSE-ConnectionGUID: Wx98I6qnTWmJUV0q7gdKlA==
X-CSE-MsgGUID: UIJ9ZU8QRkKDZw9nwkpePA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36465346"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:17:30 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:1410]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id b19075d3-fc42-4b55-b182-32dc3c6acd85; Sat, 12 Dec 2026 11:17:30 +0000 (UTC)
X-Farcaster-Flow-ID: b19075d3-fc42-4b55-b182-32dc3c6acd85
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:17:29 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:17:26 +0000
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
Subject: [PATCH v3 05/23] nitro_enclaves: Ignore the reply of a failed slot info command
Date: Sat, 12 Dec 2026 11:13:55 +0000
Message-ID: <815fee4a34baf54cea68b05c7cd5d7aaa3dba3b3.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AEBF08000C
X-Rspam-User:
X-Stat-Signature: r9oqtbj98iw1jzodinwfcp643wqqic4f
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797074251-323464
X-HE-Meta: U2FsdGVkX1/sl3sClCBkgzXZoT/e8QsQpT9NlKPBrlPGfa5YozTBKnYsKpdvpN5oVPu/nnDYaUbHj1p5sq8woq5oQCPvliLjxxDZ/0cfPnj8wsEVMUGdwmQ7w1XzplkCuC5T7MxlQov3abAQ/M9RKHvO05V47Fd9i9FYE3ZXpudiY5co+gTvbe68WAYxIE9aop1ilGLJ2TXk+78wLqMUn+nJdjlCbH4f05KyK1BnmA+LgfNsw/IEMfJY8BchEuIV7utBisJp/feHyH9N/RVw4pVp5S5HDpGaQowpkISNdFSw65188p8maSJ61+fm3jIVjT6WCPeSSDQ/WF+BnNKRjKp2GB4WZQ7rylw5sJb2bli9tpMyhEsOKlP3FTd7FchvNBzQBys3tPaFv2NGSnk5ETci2Haar8Q/K8Ehs4IIZiKb4ELNt+4agThaY98Z+pnEUUgnj1fn8z7Iq6kAaPDREQCLbE4iKF44tQ7l7TqgzDkuGSjA0LB27cKcSAV2mz5gBSpcpXulL8g2DH58AEa3qFVaTCKt1aews5gQFex2LTBYVCxrrt5p+OnuNEer3R0fBmgHd/2T6Z5Kp0ibenBZC92F33Y/dj+bJiPUyGtZFhoiBeDiCSw4Syx6CB74FeC5Upi5F6OxOZpA+C6wEtXccvl092GyPsgSx+Po143C2JBl87jZ26cxJBfFKvj1unMdWRZyLz03syDHaOWqjPiPWdAiP0mecovDEY/1fVTdZab2T2AbeH/lCjzA30EWJm18tvESaIwxSJVyb1rbxtV1z/QEJnpGn+mdYaXu8JoX8NJh92NttBFx1adKP3qtDGbPR6jp+Ot3Mn07BoQ/xKpCA6Rgyk5xsFYMVwwiXxmyVIA/bvymnrYlAAbcABdbILTXONGczQQrg8DgBqW9Jt3ewCh06PO5fxbLgWHIL3nM/DxoYAds25RMzyn/ZuMTNFjqKQVb07fQRIC1juPeRG3
 F9F6bLdk
 bOQwVE0WQXdlHXVJ+IPhPXuIlIsSQxloIBg91HDQYEmiPiZ4lo9oOnd3maXZ1c+QlyJA17XIzPapvuL9bnBF01iIsC93PocqkZ0VngMgDnINevwT3I6j/rbz6njDs0qOIpogswlNyuipaqVNx7jCfkgXAe/oRWSYA/oEZx+VYUoU2b94M+eV8I/Uqx9Kg/i7T0M3J+N123LjBia3gFa9GfSQnP/ph2A3XKUdRS4KFSpd3ZlBsglUWN2v+oDdjq8F4qnsGS2AjSAcfy10TScTeZY6juh3yYw2TlT+vedkgHrsyVWCp7FrPfijTQb7isPdMp5ZHsSlbqMkU6EqvQPYOO9MpKJm/V03qK4Q94ET+bBasuj9nrY437HRVzNesv2SNepOmix9Xk47bn2Y5O/N0jcSKk5ymVrEfg0BFrdn2nCe8CCUXIZZhYa6pq0X1apXwBvvdCFmntxP8ZelyO9LkYdBGoj+MhPfEDb6jtLVSmGyvdS63BZo5vuhVsWnK0ep04Mwt/Am+CRlZeOOQGDs5dw1K5w/pMDmT4OpZNmj8p2jJLtH5wahtEmck7pPUFQ3htW8rKwjF2q8JOPRp8l1c5fQaSmJT8elaGUuNiOOLR5ekquPyhWMStf0Xo1ADgo49TOZ1uVbbd4ZrPpAp1+pWymvJDNe3SDdjWWpymdMXWTmWI3ZA/TI87tQCF74Rf+g++6qK3TwWm3ZkI8NfYfFM1vQE/NaiRyWYz9Ao0w2dAVBmUUf24ECCIhWoGDDVqhnMq8RvZucWteS9cS8SpQSywoS+aZIQ/biEWL8ayLHsSqJFf0bfnXD4UZ/QRJ0MALnAGVbtI5O2iwZvWQNfWf1Byn3+satRPF1oorDb6gzNCUAm8/4XQGy/lIIjAnGl1aNqgHKL12xFqYkOvIV9WBvtuxuuDmKh4CAQo0coenH1dKDKYVReSIt0iSENZlSufQNVf4J6A8clVIyQ5Es=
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


