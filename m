Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10BF2606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aKvP/Gbh
Received: by kanga.kvack.org (Postfix)
	id 511386B05B7; Thu,  3 Dec 2026 20:56:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E83D6B05B9; Thu,  3 Dec 2026 20:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ADDA6B05B7; Thu,  3 Dec 2026 20:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC72C6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:56:41 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 47D4DA7843
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:41 +0000 (UTC)
X-FDA: 85504636602.28.B9309B0
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf01.hostedemail.com (Postfix) with ESMTP id 815FE40003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="aKvP/Gbh";
	spf=pass (imf01.hostedemail.com: domain of 31R0SawYKCLgqspclZemmejc.amkjglsv-kkitYai.mpe@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=31R0SawYKCLgqspclZemmejc.amkjglsv-kkitYai.mpe@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349399;
	b=e4OwSbvqAalAskOjs/SS2cZNEz2ECyFtPtYXLCbOZZuFPmrj6k8EWUSBST2SBiDfCbsa9G
	8frSDrbxiACC5tqENT3J6Wfnc+06bm5tO1OzH+0vUF48HkH4UU2eevCxo9exymd7d8zJ5k
	CsIFT+BSysCHMaBYy1pTc6OcOIizwrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UEzxysLHUlnOk1XtNOc0ZHENXG047py1CawwP+iOaEU=;
	b=lHBlb65Il2s39TG0tVKlw1bC+ZqIGOyhgOi8PQRrvseIzuNPkK6YlpNFnbswHlZfwWleNa
	2oIr3hi0sbehJlCCZlm5q12oTyMUTUm/S3skEU80HVPylOO2VLY9Zgh/HAwWs9niKpn3Jx
	3RjgphihjyFw4ONmu1XWJtvxWZUMm+I=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="aKvP/Gbh";
	spf=pass (imf01.hostedemail.com: domain of 31R0SawYKCLgqspclZemmejc.amkjglsv-kkitYai.mpe@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=31R0SawYKCLgqspclZemmejc.amkjglsv-kkitYai.mpe@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so768521eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 17:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796349398; x=1796954198; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UEzxysLHUlnOk1XtNOc0ZHENXG047py1CawwP+iOaEU=;
        b=aKvP/Gbh9MNkHow2mcWsz7Uc9ADP05UDOauZxqMcrjv2C5lRe7o67uIvzeCsOL0asg
         Rs0k0S4EEHsaZ8EmxUVQox2dGxaraLpmig6k7j5814kIfGsFafY8CWqv9UGHHbPfgC8y
         qUFzQPO8o/46usVfeOsxElkud9P7xxk4qEz9Zb7XMUnb9P0R7Ey8Hl2RIfeMM6RkrOSn
         xvO8Cg/4VHxpTzJle+RyCIouPxlYXS+W5hB5CLftSLL4dTNs2Cap6Yn+xkII/b5V/tdA
         f+4NGBUbdyarw6PE0ZlQG6Tf9YNDssY/QtKMdh/bGk0zOwbCBJ95XxXt5lalQF26vtxL
         VrzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349398; x=1796954198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UEzxysLHUlnOk1XtNOc0ZHENXG047py1CawwP+iOaEU=;
        b=eF6/2+tagURPAhTA5d1JbOToS5QApdiCPsP3zzC4oA8V3o8PXW3+LMNSdG/cZj0JUB
         EkOKiWenIDcN8IlsBzUb337gcRbN2gnGmgbc0td60FRtR78A/neZ6gmeGCTnHXN8vxm5
         5t78WthCQs9FdnFfVYtiV1hn+rAxLBlQA6UQgFkVBzs2yog/cbBDhZYnDR7BLpPSnMIV
         RJFyMvWPwFZAqOsL9Es5sh6nL0JrKuUSi+AUo7t0IvHbcfaBAOoB1Hqg0q62mKQhmpJ2
         zaD3mTz5glEhpCagxV5jSMAk+sNL5oJFAxhcMZd4F5oaTxIrwWuFoSbENmshsgUi1Nxd
         1WnA==
X-Forwarded-Encrypted: i=1; AL+hErEJzyR+nExCQTk+qreP6W6OOQVY2GLBKIOB8ZXBeJKmPJlfiyvZOVhT4DLmN0iitZLIMvvd5g21kw==@kvack.org
X-Gm-Message-State: APuU4Z9D511qILm36z1m+YcenzJXL100Kd8MhjiB6r4/iAVG+GaRqMdw
	cYzb6HzzIKssBjqL3arFN7XzMkh4gNXcFFH12vJUN75PU/W0qPAIflp5eIZVhHQfgz2G/oIrgVD
	d7NF7xw==
X-Received: from dycne3.prod.google.com ([2002:a05:7301:c83:b0:383:9b3f:7909])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d196:b0:386:b526:251e
 with SMTP id 5a478bee46e88-387520ee565mr593822eec.10.1796349397901; Thu, 03
 Dec 2026 17:56:37 -0800 (PST)
Date: Thu,  3 Dec 2026 17:56:29 -0800
In-Reply-To: <20261204015630.4095988-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204015630.4095988-3-surenb@google.com>
Subject: [PATCH 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: yxskhpg73men6haxxhe6duxn4meyoxrf
X-Rspam-User:
X-Rspamd-Queue-Id: 815FE40003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796349399-394032
X-HE-Meta: U2FsdGVkX18rDVEcrUUrIhaOIVhMJJHS1ITDNwXMJ2M9gbdgAQMfVd3c7nc1yzvAvOwEZGuSavTHiXpzp8HMHlWVOWBcbb+l2wDe24L62uaV5Bu2I94vj2rV5/sihLhWcXyjwlSsEPKdYhZaR9z6CAO+tde6VquXZEd+48MpDqp65euzITbXP3Kn6GuLYEMMpYOc5RH7dZQ0PHO9B6aEVVTWHlasYeE9GESf3lWPA/n1WWoXULxZJRIbeJ8KG77UrQ/wcp8M8E6HksSjF1FHn+w9m0PsKa2nsGXlW1Qj151vTkW+N0GvoVutPjhfBkyfih3aQb6P6VZuTsOdbUZvUEEbwUV6Ip0TDmbuW/QP8WJGcryuIJPIbjUCwrV9OiJeFbyCNpXN+qvc1yUUqC/ldzYSFdzbsONB3Nss8pdiUtIiRydG/LASF3UoMM3sllafWv2v9UpPvOstQi0gY9Err6tZtyasqUCEjPaARsbrdBFyZfRLIjkETpsSyBBztzcIgAYs++mNfjLf8tFxYAVMs0ASovOPTsLh8k3hrHNXdWvKRybAQdfFeWxDfG08WPlHAyrplwgoDSyxsPv1OJkFS2uUj7oPffKQr4uY8DGHUiFP3PiGfGAUrzg6e6ClbbBu3G1e1f9H0nCqP/lttqRxwHkxP2Gsw9ui0IPP1EJeTxrsU2fBgHYXDOJhultK2bMUp+da68QWiDAhV6Ymq5h1m1QKUBRTghLSbO9P1aP0LXjsaMn+QJ9bGlMlIRu/GeE8Eby2UPmr0zdUV1GVBxzPpvSbxiYZ8tYJDbEDrXrQYRGpqxIzkGy3m0SGT7onttau7Dcs3b1pwhjt1vhnnDI/cymJiAi9aA4O3hXdrdPvFnEQIanMfiIjGMTjMIAg0390o20VMer+q/+MCpDuabH5vzglF4D1z6qji3E6rjSYGua3GA6R2we192kUm/YZgffDWNiBOnKNGAuWpb6qp98
 hpzQD81U
 h2mcljj3MTJmU0riaBWLgML6ewPo7C5uQfLHyQDXz5xxiN10pN/6o2ZdjLQ3bvNplDI0QAJHuqhzr4EdcgH1L0WkOoV0MVCOCLLhVJbGfutwbhZvCW+0HhRSj259YBNynaUgSvR8f3e9KEx1ej6a3OeOUx8whG9d/d97FcDwpHFAmKPBplWUIxdChSnqa8gvRtACdG8l4oQFeR6x19EtoPod9IQ0FLbP9sQZfXTjdjalRbOoW1y529gG1v09+aZuGZjXyq7H1XTdusnMeyTXh4ZEQhAv9AF/e9/jv+amRpQCV4kvpoI4HRpvigpljsweAWV9h+Y+SIhAi/SJHPaXnQp/J+BEt3fJ+NdDjaJTUdm0RSkUAq+BX4/z7oYWf4kXNnpWn6dKsxHSzT+kUKfjF113EsemoOxxDcuhJhzgTrUAVSXV9wjQkfHBktu7PDgwz0MHDVJrfwEdq1rBTElWQTcl53hesvNPYMFvQbEvMg7++GGXlGwqUKvb+EKMssvqu+2+hGa+5LwBXxj/DhacVOhlqBJ55NEzHG/H9K3q8A2B6seeClnWvnvXc0gpXIKHbpwNV+LwAXG3jAhBy/toK2yTT99XR0VJU1MxBs5VfiRueeGi3+Myal7vfreYesnT0Scp0DCORki0HC+ON2yGcomzP0vzKz4qsDHR3w3oiQxL5adn35RGroPiV+pXrxksPRWNiLcQtfBqIEVjlUiJ4vPj+9Nb4T7pFs1vWvAdgwsa/biKs3jVtNc8JTcBVMIQT87pOzRC4d8VKfb2ShBJpm/wtVTfXBOehKiGOPiX2Hil/+m6ySpH0JUY1InkhyAXFPLOLthrXzrSlcSxszsK41H2+MDN+sF2SDmso3hm7e1qiANXBw/owZAhBdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
merge the range with its neighbours and rebalance the tree, which needs
new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
If the allocation fails, the area stays in the tree and still points to
the module that is going away. The maple state is left in the error state,
so mas_prev_range() returns NULL and the padding is not removed either.
If the allocation fails when the padding is removed, the padding is
leaked.

Use mas_erase() to remove the entries. It retries the allocation with the
tree lock dropped and cannot fail. Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock. Marking the
area with unloaded_mod replaces the entry in place using mas_store()
which does not allocate and therefore can't fail.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/alloc_tag.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index b4e55bbf57f6..7c12053445fe 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


