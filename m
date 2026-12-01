Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 983DD606A33E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPSvJkOf
Received: by kanga.kvack.org (Postfix)
	id F281C6B0610; Tue,  1 Dec 2026 11:04:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED8796B0611; Tue,  1 Dec 2026 11:04:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D79406B0612; Tue,  1 Dec 2026 11:04:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AF6926B0610
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:04:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 270AD80F25
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:39 +0000 (UTC)
X-FDA: 85495887078.06.E9450CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 629CF120019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RPSvJkOf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796141077;
	b=35aO+5LxazCnM7ELGY6ef8AJPZI4PNoc3C49lQmE256OrTeXNHt7Fte0htukdkuxX41tls
	+uySK8dWIYDVXq2ObmRmngDTT1Y0UqU4vqkF39jYzotuSICcBW8lxEkjdREsZ1qFktMuBY
	WlqTKLJPDxADUm3MWOYbJHajKenJipU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S4RMP67kPkZOvsAMQrNvIIrWMOHqnKrh8JbsdVYAFHE=;
	b=kkBIo6X7hGGSAvqWRpZd37I8Wed6hHKg6X20rswGKKl9r6bKHzSY8f5v4kmWiNHzLVR17D
	I1TWBiYiBj+hvMzdz/mGEMxUAPOCCCjNDvyvrTssZrxSoHOfB6wKWMddO5NpAFId3hPr86
	3uoZETt6Myp4yKvKpFqckGoXoyNwOiM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RPSvJkOf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D885A60A5E;
	Tue,  1 Dec 2026 16:04:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0611F00931;
	Tue,  1 Dec 2026 16:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141076;
	bh=S4RMP67kPkZOvsAMQrNvIIrWMOHqnKrh8JbsdVYAFHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RPSvJkOfumobNOWAGwlMc3Mdlbj/ERQLdtOAk6ZDFJLvPpkHaRmKcJlpgk5gq0Zzr
	 uwzu3aiaUf0Pc/yiReIU2IVOxKFj4YiLGwpARsVPxY8ujE70DvHZ55/5DAMf3n9rtO
	 BM/c4WsEWAHy+cEVID8IXYhh5929ly03nZP9HNaKsswEijiAk1Q7k+P0S9MvsrvGmQ
	 Xfil3KkjWWPwkk9lNxsw3EHN0lztDPPb5n6X4kQVeCbea1rzvPqJJbvZegjWVvYkCK
	 YiBIy2K/FFCAwZv/HcldfwTgjLQzLipBgZwJJOUI4o15RwSHiPOavRsQU367pgL8jQ
	 TNcUTybWI/d9A==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 01 Dec 2026 16:04:19 +0000
Subject: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
 "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 629CF120019
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sips6tn9f47o5qgcbc8izbbzh1sfobxp
X-HE-Tag: 1796141077-605665
X-HE-Meta: U2FsdGVkX1/ShVPsB+SYa1mpARf0YOdf3X6XtoiQnDUJKUF6edFLxpR+lu+2wUx99bQO6cjIklDrMqGtjnx13qQwty1lkC7sMVQ/FZtXY8HVc1On7TXZ1H0qnXbnxYNSavyfx43hiq8PqZgLkb8Ugt59n56ffM8LGHgdWjr4N1zs3yPFCfxgJSW0l44+CLRYiyoGz/q77+hBk3LdSbwrmKSUg8W1MhFd3r20/s++nHA3zKmNhSqielz7tDGiV0tPwk4mP5vWORbiKuAymIJPeZEZ5cRReRTDCb0wxPuqq4MBD8W3OI1s2mPKvGVJk6acpW+QX8Qgs9tE8vJU39lElK2GwNY8xsjbYTm1jW7QOPUIMu3ltyCbzSXfa89C/FLRYwDu49wbnh6aM3uzjUma47gJDX1fcBqX9QN3RYCPaqB4JSWuJGK7f1lGWubO4IadAN/s6SkIZFTsE7bTmh4e/f+ymgayM1kL3wj6jGmcF/ZxW6y/NVY3KVJ0Fg+BZjhc20evFkdkORQmJoOUZilt0Nkm7w8L7/It7o0z+spkJPVAEaE9s70GnN6zFkDEW/ZEwbKmIk1JQxwJXNFu8ymv5hqrKnVf1NbMPCR5bmwjNJ7BE2w7QXsa30A+lrzekCxBAZmGgos59Gu3p94IXgIk9Ke0Wtak0KKgtQKQwb6SqweYAxEj5cYGhFAi/6j0AQmIxClP+rRox/4FZVMSDgsUBjw/JnmJ4xGfHqyGymOup0vjqa3giMg5Jj73bLNcCPqihdvtye0cL9FN9jibvkmj+JRrJSQRDk3IRaneH/DblUl955a48E4EQ4cmprdEKaxL49B+rxM/Ym+OhxmNef1JmzfeepcFdliiDSA6bHZGefh96erHhMEboeJtPcNaYj4eM/f2nD2L5vyspQ4EttqvMBCwKSoaQZKcq1kArFSN2jPwxgRySo7mxeglem+7fq35aQvfGNgJzrVaspWhqnM
 rM4eroiX
 ms9qV6g2AHzYqt0nvWNx6NJvH41kEFmBFKHD6WzxdSA4HKTfX4mAZYg5KkeBr7x2NT1LqJvHe374ZeVeiY66jVGZQtO1xXOxwtVOBWIA4gaK15JMu5YFM47SgrfCRYoKYvrtaPJPwQuz7+K22eyzH1xkgNs3+0Kwisd16UmjMQIpw6m6KnEFF0OF4lyWxmHgj5XSem1sb6VQt84DhzVXk/UXBmacA5XcDLHcv65WcFmXa7/bo1Ku3neVStdl3mlhy4OVA6J1qGdJhMv9kRnVdCdfn5O95I3rFHZ//HtmlArKlnPDNwQs0QCXW9YoD3bifNHA4FAtda8gYSUbdc7p6c3rI9fUTUCn0PcAFJvFYTd53GMeGoOzE7uDyeKGXqI+/+PvFGbqVoEYCQmYMjXok7+FERf89AHDi1FcHNHmeJqxZOgaH/qSRKDXbso8Tmv1TcKsRRGwLVrYSnKKby45bFVu2oYmx3B3PtM1Hm60peX7fFcYbcpUyacKoOEfmBUUIYQMUFRN2WEB4Qd50saUfbgZ1Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4eb8aebad2ce..1607165b4c23 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
 M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
+R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.54.0


