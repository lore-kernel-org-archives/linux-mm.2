Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B62B5606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:34:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 17BFB6B05B4; Thu, 17 Dec 2026 10:34:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12CCC6B05B5; Thu, 17 Dec 2026 10:34:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01BBA6B05B6; Thu, 17 Dec 2026 10:34:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D0E7B6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:34:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 63BCA1A036D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:34:21 +0000 (UTC)
X-FDA: 85553871522.27.581995D
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf16.hostedemail.com (Postfix) with ESMTP id 91BE9180018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:34:19 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf16.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797521659;
	b=R0p6ZLpzaHWzHCP0LOtnGVkVUv5a34luFzlB3LHJLNejTyCz4WyVZ2Kl9CSJoyOmuFgn8n
	PK5O56AbQkGlnXOps0XA3yKzdoiarGP/QHhdNTS4UOs3u6SuDrEhhmDnVjeLPVpYjB3kwo
	b/UuBzit8+/jAmUPMJvnlEKKsy1Ra1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797521659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=aKwoCJWRMecft60LEVxbJz/Ip64Qf3jhGdadmPnuEDg=;
	b=IkgGyVdZR0VDCDbxtQMsh2qRsOz34Mr+tj9knuKL6srL0Cy0cWAxgVxqdV/YzlYyGTwruX
	QVjst0ZvRZatxQ/wbL2dzZPruZxcqt1DiLVQ9Rjfdo6E1GkVf5pixZ85PcWK6gUUEBK1Q3
	g6G8XZ+7nIc9/01sGzImBnIaG60y9QY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf16.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso8295425e9.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:34:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521658; x=1798126458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKwoCJWRMecft60LEVxbJz/Ip64Qf3jhGdadmPnuEDg=;
        b=oRZgIcgYSy8dgTYMVa7m9M1OdMHUGdvYxxZpwEyKV7kkjXnPd30EVDzUxqN6y8arTk
         H9Mk/izPp/eLGGQGbBZ40dW84QglaYUrZvvTS4VdqMMvmuBC28VypOYHS9rf9muMQJrJ
         xh2ujZNFgDyBCtHsTjN05DKS1XglsrCxToppRAGhQ6qPz5eY719I+oZlCy1GpAwSqFBp
         Mky86Lr2qtmdO0POPvkDm+Or9LIxVD97+VNYdhS6JcgOePjxnHx/5KJTxxlnaqtl1l9+
         b9K4WI4nSdUA6wJ3gp0ndgt+T6uUfD5tDvLg0tLranFDJh3EVnWsJq4vZ5o5maM5dKdz
         dJYA==
X-Forwarded-Encrypted: i=1; AL+hErHFF5jeV3tt0IWeTk570d4wTQaCkgCgnRVghbzx22sfd50fNjYSI7WOk8iOvbn21RvxGaBKWwrbng==@kvack.org
X-Gm-Message-State: AB4q+uF3MoxQbACFT//5QO9Sy7VT/3w/YxT+7ZBv6P1AvsPl0MDrKjiI
	3hi/gL+D8BvhN0bHswugRoM21P1FH5WCEG38qu9bhtciGpjoOyg65p+n
X-Gm-Gg: AZFdTZeznzkIaIWrFW5GEL8DW4NqtxrW+AnHqpScqTKou782I7BoEZUnCVj3a5wWZXd
	8APCAs/0hNWh+yXj3NsZG2EvaySwEc6YMAxcSaCod2h92xNzHTrrTZd24r11rXTbtvYW4QJb5aU
	qjFACa9R5H+1aStunWgkgpXRvt0QlcRgV3vBxGtk/YK2X8AZH95QWarycNEmH/rZnqdOLk6y5C1
	J+tWJ2gsnla3DKfJiPPmX3TMpz1nKt2CUV9kc9hhCfS9rC+q71bveQ12d1eIMp2Pe4pklOSG0N3
	uZonMvD8SGXbHMfGUV+GSmS/cMWpnsmFskKUyUbzy6B0orVu1vZ7g4/9FeaM8WMHNHB2/A+nhCd
	bPPDVva/8oJ6IXEOjdnLXRhG1fZ8TpT0OptPk27ygyVIcO5Z2hbZ8Zbnkpv0FnUSVxkpZlsXcio
	kv6Zu97YWMPt1xsWh/r3gpF/oPYHDDWTDARjVvx/R3ZbZ62r4t0f3SnRm+eNyrWmdHmxFS1d/ig
	m4lKec5OeA4HMgOUb6UVLiY99qdvd7QEoT+zihPjT3xJPOGDMioqCY4X3QMtFrfvm6N3ZDVqE0G
	iwPr6yqzmoiivwqhdYahNSl4nWRTcvFR32zNDE44l8vi/743k9KZeuQQoJthYt8aS6c=
X-Received: by 2002:a05:600c:6303:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bd9df4bde6mr42816815e9.4.1797521658063;
        Thu, 17 Dec 2026 07:34:18 -0800 (PST)
Received: from tiehlicka (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm214545815e9.12.2026.12.17.07.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:17 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH] oom: oom patches will be routed through a git tree
Date: Thu, 17 Dec 2026 16:34:04 +0100
Message-ID: <20261217153404.454039-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 91BE9180018
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: ekz85nsif1pmzshaiu75rtm8t4aqqcjq
X-Rspam: Yes
X-HE-Tag: 1797521659-222387
X-HE-Meta: U2FsdGVkX1+MNg/oIh7ExgE5YAo4b8FdtuNMZdGgrYp/OOOyxdEfa7QXYRkV3rvoEkcn9WfJIPMY3ezAcAS4czuhlhyQkRKnPDCdW2Q6jcd/Ty4oU6KsB3NrGeIHbYkoRtoS2A87yqvun8W3GPUn+JqIZ4jfyHhtmBOmpis52mV7JtbUfKq1W7wVS25OHLTPHHqOECOwf+rV0NfjULhE32a+ueVBoEpWqu0Az3ufR9LXs3s/uA+fTHCh1qkFjtYhB51r1Hje1T45JDPvNL2cZiEw8ihzQHKrkjQy+c6f0DaUu8U0lDM5aE5LVA0aBOag8dQX5lsY4pf8xCSVTTtz8mUxV/0BH4KiSvCaoMcwJ0rEVRPldCjAolGI3RvthwxeB4cBeMvPVUxk+N6CGMoxjN0Fq0MktPERMj3GH8XafyYe+WQBFrdwQN1y4VDts08+VsYDdMYpQM9apDplGVE1w2l41mf0zMZ2gZ71VlVH2+x/tIzZe/7fM5olPaDYtmb6P+30l4jBb67mEl4hvh9a/+g3YRg1wYPeRI+FUcXMHYfbz7bRM019zBkorOA/EHfWtHBuM7H1ZfDYhsGK0dM+i7JbnhBqC46vqoVIHeLHzCRq/YH7xf799cPLGTwjSKfEF9cal/PGXFTX6KxnJRwJ2rarQH3e9/V2ElAcxIp7U07+OpJi3gXF4yOUi+wyQBR1HAWfRTO4q2zxu0eTveH0AXesyxoIokH4+DOa2B4xvVebaaYv5D4gLU26bGFYW4YAQfDmEGLCxZzBfBQqE7AkWa2daBKnn5t16ItBkuAoCFYzqY1wicyX0YB0EJm5JazLLlsdZA1/kiXw44zrF20Z3dQq4d/5k/sKLeSIb15I5+5s41ew9uClWutA0OPSZv3UPN/0FuRYEOFO7YSznmGvQMFUpyRz53hZRNLdkrqBGaMYBj0KAGk2/DUK47MfwvnrdC4a94jWLWDMBvDI3Ty
 J7Uw8btH
 d2O8KZt6EdXzqNTWRBMjFgFXYa3hE7Nerjv7QwL8BMGy99RlbNRQd821N3SP2BWfnnKQ8JaoD6gVaNy34t2Y1teIFgXW+YM1/aEGOgzF5YAC1zLLzR/1PdZC5Pb6wbYKyDsunfzAA+CWsd4TqhWO6fKip+v3gGF7HLSYJdXZmNwkUsYC7/L2XJDGr3DI2zM4tOcRXnmT6UEZbBJrPZ4cubpTYAZRTPYmMqojLQPtWjYxQEWB8JZaDE/Cg9jRy8Bnr39YBUk4Q6wf86jzlU1DS35vQdOp+IEAoZayINNOhLjNf7ruVoj9ZDMnfEU8fhilvOoZTXW2GFsR4Rhb27IKd9AjE6kHoL8/K1TjWgDhzdmEqSPr1vV+49UkfILfi5R4kdWZMwVIrp6AsCLnyV6/qMmdcYJbOGqasc+AG7MqVSkmTum5o1KrCahm7dZ9polrXW1ZjGpnpByFMSyRaW4n9PwpVYl4XT0s2cI12AvEcgvoLEdqUKO6v6UaXtRA7vQ2ssKRHCvg+zuQqVXxkggeoT+R6WmO26jdrsp1oZB/s2TQt7BcoVf7ObGG5OBHPu4BvpFx4fxPnqbyXiWjS5Kc3pblxE05zgnoBON7l4aQBqqN/zDMiRHatB133HfUcmS87d1zF2KO3SXPNkFQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
entries) are maintained through a dedicated git branch in the memch git
tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
PRs will then be routed through David's mm tree.

There are not that many changes to warrant a dedicated tree so this will
piggy back on the memcg tree I have access to already.

This is effective since 7.4 release cycle concludes.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4..c4c4c4603a5b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17758,6 +17758,7 @@ M:	Michal Hocko <mhocko@suse.com>
 R:	David Rientjes <rientjes@google.com>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next
 S:	Maintained
 F:	include/linux/oom.h
 F:	include/trace/events/oom.h
-- 
2.56.1


