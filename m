Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0583A606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zALnrxZ5
Received: by kanga.kvack.org (Postfix)
	id 9EC056B05B3; Fri,  4 Dec 2026 12:32:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99CAE6B05B5; Fri,  4 Dec 2026 12:32:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B2246B05B6; Fri,  4 Dec 2026 12:32:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 160CE6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:32:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7BFF88054B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:28 +0000 (UTC)
X-FDA: 85506994776.19.9DCD314
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8565240012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zALnrxZ5;
	spf=pass (imf12.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405546;
	b=Nku87O2L0myTZcSVoQ+w6ixVIjEsAXFOaWSB63SgVdcgKkPorF9hLhwvR6VifRYzMg0XUv
	K4DqdyK0LVztXM7oWZOI4KeEcNR817YSs8ID5AobmIVT3CwGKfDQgaFZfq56dNlhcHFp3y
	8idLgZdQZZQ59mcp2qqgxAOtr4xqQf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
	b=yv2CX4NxN5Iyvlda47dhiEFrZ5qc+DSVhD5VUZ33M7YRaSvkOkXfm4kGncf6s/eDtNauB8
	ELrk4N9hF9nraoDpJ5Hv3i9HuPBx7j1mOHnwB3POzHfWgjt8LrJB4Cw2qPcJFrSuzJ2jmN
	7xw4zpIQSSTVNr9ayY/rvlhPV0OHgSg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zALnrxZ5;
	spf=pass (imf12.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso654308a91.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405545; x=1797010345; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=zALnrxZ5lVhZ2wSNnWsl7SaP3Z16nrcVxoqTYBiwYCvTtHZ9+NE0V/notSdPsLbJiN
         eTkJEBd1GMss2krfn7tCXJ8NU0CM4XFkvzA49lhaZAIVdwxf1FNgnk87an0MwQlvBG0K
         +WLZFo5E12hABL/qRPw7mVdR1mWW0qasmRP+XHIh/c6FNhfzYoTEeyIi/ir0Hzv+veKo
         Ybiynh97h3CUpYGa6AiBr9YOjUdcJnTosKTwKkH0l/dRexB3iXtP0nguLn2Yj1TwZ40u
         tLSgAWXwDUTw/mwxWwrU0cp/iFtuYsn+CTEQzlI2xB+p3Zw0y5uWfNT3XjqR+4BEcwWQ
         588A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405545; x=1797010345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24lUwjwqfg6SpQGCXFRuGBVTEj+R6auOWB1YBxvI7nE=;
        b=tfIJa/1LF3BiaSNcLVc1KQUdHZAcTE6hBS9S7OxbU0y6kiqMUpGDAPYWkTTGHjG5OM
         ArldApC7qcQG4UPpPi8StcEVWByT/QFjGZQJT8hDuxosxvfkqAXIM7O+Vei2QOZ/FBNf
         rUkvQwE1iQ7dLmeii4fkdilTfuQvxkIqPqA2u43gTvpOvUB5RKMfijm2ehL/eit4Oros
         VIdTtJXaWQJSVtGWHtFs6qCxhn3RpH6RA6VSTsYnqc9QH4/xayU0VCZR4M8oEs55Li85
         hgYL1Bl7Gsvg9r/AiN/aBdRUv2q+a1S2+lKvIL3q4TV1lGgHyIbCKkEEbWn3tzKvASb8
         SYMg==
X-Forwarded-Encrypted: i=1; AL+hErGNKfD/i+NqZQSamDcX4XM0RouaQNHB6pmEUxOcbiL/17dtw2D10s9u4BzYkQG3M02vz3Q3qNZl7A==@kvack.org
X-Gm-Message-State: AB4q+uE/CwP5wOxJBcfa5EW5tRvCyCfZ5oIRIJLMYO26QIPXDSn+TTH2
	0XLYjTk5JgVcP9NnJ7NiIS1tyUX/EP1MBBB/aGLVtqOMAmdLnCN4eMC3
X-Gm-Gg: AZFdTZfipFi2zaZSwbNTbtDl6MVIn+ZSMZdmFPD8xtXu0Vo2olj940oqxyrt1Q5dv9h
	pKe+bC/mB6X98nx6taVUKSkjR0Dt/g2qEz5noJSBqxEjwJytZFWXFdd7yW181uKYZrum+3NX34k
	E/UDqCLLNMFgXYDXwUvEArLgmeARgM3rfXvcRp+8/SaS7S7g433rSCHfigLnzloR8zPurq2zwNh
	x8+0KGiNTPJXcDkJ2zAuKQU6M53ySELiqw9Yo3+CFNjxnyGZ8HYvccE5OQdhJUX4fW+Tz2b+7c0
	TnP/Ddmcg6HupoN/dOOBbp2eVoGQIjnu++WmOkgMLhaqDl0cgwsEgAOW0VCc+1llY/oCDVBbSUi
	hProniBDyfU5Zm8CXnJ6TFot6fJ1ZMpCYV/9+2xO71jD2FD7IAzp0UFzJLQahIcSeoV/LTbkP6C
	dl5C80SmTS598MzMjXclnwpnaqhbYddIm4TK0SWdz42B5DByxT7PwX2fsS768xhQIcVqE5R9D0I
	wg+ZmRLJulvY0HYo4DdZwyu+c3zHaYhBlVVPJ34xWS4ucLsv8JkwMmp0udwCQt4eFu9hzhJbrgP
	KHkLZS7KpUQlCPVeHtdl0sghdVWOf84zkp/jYkA=
X-Received: by 2002:a17:90b:3c45:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b5e0636800mr2515604a91.25.1796405545185;
        Fri, 04 Dec 2026 09:32:25 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:24 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Subject: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 05 Dec 2026 01:31:56 +0800
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtowxzSq4gfrottwKmkVgbFu
 w/2DvAaFjGVggEamlxadN8wgO8AY563JKRvDIDs+OnZ9ZRrknN9UcyzJaFPXU+lmGyvB0VmHh6
 9G9zisQM8TBb9/vdxuu8fLdv9gW0AAAA=
X-Change-ID: 20261205-hugetlb-charge-multi-cgroup-c222845080f1
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3
X-Stat-Signature: snkw4t9ipwc5qpdgrm3bq4xow95sdoea
X-Rspam-User:
X-Rspamd-Queue-Id: 8565240012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796405546-726068
X-HE-Meta: U2FsdGVkX18gwUtpfsmHmG8DCTbn36Zer/18/EaekBP6w+thA0LpF/UBz/iNXaU6N3nKhP2aoM+Z5XjYLEwxjL64RUq/EEIETLYCwUeYuVdDk9PChSIAj4+9DvMpxkZ+PpxWR2y28xyEnzEdDJdm+/jz96E3DP5BE0Gb1I9QMRgWsiaohgRzZzUtDfUMt/1Sr+SAhy+AIBix6QK9+DqQS8Ylf5ftLkIML07k8zVwmcsGD1Q6hUeCLUtiW63T3iV8l2IUqmkk643kgalEWIpzA6xg+LWyXX8CaZzfdI/Y/EBEYgn/UFzQJ6+GePIV+EPPxx7DljjLZLZORFkRhDme/pF9K0IqfMLLCabT+wPsBzkk81cKn5q7OZJcoqonDRoHgHx24RrEyhNg+6/3BDu1M9/1m57JZadupYMusx8SSnumS5eb0VK9G2UsXeKw1TlY3MkawmlgbydWTQqzyW8JQu7UTEJxVIbPvZjR7UbeENKknUPTAWW66We2rxoVTkr/7OGqE+54auXpDFaqoU2iH6z9fE7PM0QyQFjFmLGEPlLPsJD2FSITiYs0er9nPPtgC1wG5dW4lWWbdI+ag4MnQMRx1OaCwfh/S63R60NrB6BvmruiWZya42JLGV/rvF5hOKfliO0voaK4OzPVPDU5i36KVj8M8cz0iCQ9j2Dz402iGp9x9oUNPSRUfEw8EVJpa8NGWZ8+Co1YJp+2UXd7sxkA8ktzjSMjLyp8whN6V6bWZRtcSSc5T+PZI0Bb2jabBjnbbXSTB1lFE2kXGXAcvhaSp/XoZo0z2JGMzNGnzJXEW2HW026yD8KvVxugzMeFje0aGg3C/0xlpcMR1F66KjzgEVhG4ZyOeBMZ5JiEq3sY5fg3kZiDDYIkuVOTi3Xzq9LKo3PT2EW+wBUvuIFkKXMoD91vkTRceBpvkllbUZUXNkHEALm5zB0vcf9Bc9SyYyJRRzxuMPrHYUi1sw2
 F777+/nY
 w+KkuVnMdDGgutG2oGKDqE/Fh9AhDeldrJoIJ62xsRcEX3l7W2JxulopiDbL8BdsHe1BSqYbKrLTChhFxv2FGiQUlbJiQHrIYo145TEnlYB7RfwvLFAUkdZ1e2TJpVNmOYr0t5zInb9INxf/bZfKgZNxKQRZbrYBmAY28J5iYWqPp8Gt8YNMgOFqmaYNoz+vLzUqgqIt7wVAsFC2/ZXmqe0NdfAwf8urEk4u6+lL38u5bQcu/jkcQZz6EoKkqtgZjCPnmiQh+Z1WMHSC609lJ8EzZGjX2y1ibJeZt7Uq6yRhvJEnfGOoPe6YZq1w0ZMj3Ou+z3M84xjNRH8Ku3Lvf6SWTYe4YExs1miTt/Dp0RPEnbpEMoiKrGaDiZYUJ2WoIHbkklVamW20Q0ZBNHm7bg1jwA53e9xd/surRrV2bOZ4DWjM6JDPP22kgqYMYL2rciDcXtYi4+x/RQKdXR+nr3UauvEN7dXEWCI9u3yBI2igg7vZLTdxnkiWBTDizGLkYgmiXd3RuKkQuhLtmAimBNHlBdw7LP09V/8ulSSVbPt/fIgnoqZbfVkUNPkdmJlScEpu7/zsUdrgcaS4ZK2SUKf9+482ed8FFCqGKlLz5wAW6YogSelEWYH1/gcu14ndh5CHjmMLN/AX/gHDZL/uM2h8vofW6yhkl7GJY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Song's "selftests/mm: restore hidden hugetlb reservation scenarios" was
dropped from mm-unstable because it made the hugetlb category of the
linux-mm CI time out [1]. The time goes into a 60 second wait in the
cases that expect a reservation to fail. As there has been no follow-up,
this series carries Song's patch (3/4, unchanged) behind fixes for that
(1-2/4), and fixes the multiple cgroups test it had to leave skipped
(4/4). That test failed only because of bugs in the script.

Tested in a virtme-ng guest on mm-new: charge_reserved_hugetlb.sh
-cgroup-v2 passes all 84 checks in about 62 seconds, and
run_vmtests.sh -t hugetlb passes in 87 seconds. It also passes with
KASAN and lockdep on an mm-new that includes David's "mm/hugetlb:
various fixes (2)" v1. Not tested with cgroup v1 or other huge page
sizes.

Found and fixed with the help of an AI coding assistant.

[1] https://lore.kernel.org/20260714021630.1063823-1-husong@kylinos.cn

---
Kurt Lin (3):
      selftests/mm: don't wait for a hugetlb reservation that is expected to fail
      selftests/mm: don't use killall --wait in charge_reserved_hugetlb.sh
      selftests/mm: fix and enable the multiple cgroups hugetlb tests

Song Hu (1):
      selftests/mm: restore hidden hugetlb reservation scenarios

 .../selftests/mm/charge_reserved_hugetlb.sh        | 62 +++++++++++-----------
 1 file changed, 32 insertions(+), 30 deletions(-)
---
base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
change-id: 20261205-hugetlb-charge-multi-cgroup-c222845080f1

Best regards,
-- 
Kurt Lin <lylin1023@gmail.com>


