Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97861606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYrgR31T
Received: by kanga.kvack.org (Postfix)
	id 9F3886B05C0; Wed,  2 Dec 2026 01:15:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A4626B05E3; Wed,  2 Dec 2026 01:15:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86BB66B0602; Wed,  2 Dec 2026 01:15:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65CD16B05C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:15:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E3989C01E1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:15:27 +0000 (UTC)
X-FDA: 85498031094.15.656C6AC
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2AF2180007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:15:26 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AYrgR31T;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lianux.mm@gmail.com designates 74.125.82.52 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192126;
	b=VOrO+AnXmBMJqltm88d6sxaxR6UBUEWIQDjHzQny22asXiGA1gjzWQynTi31+J8EKiSf+V
	8thR4ZfL3SqR2wwVpv6MY47A1Yq9wYugHaGWynMJj9kdVKzfKY4debIZcam3T1FBTMGwsL
	Uflf+jet1Un7iJ3t52rZJdtTAF2ysn8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
	b=DO0TPRiiDq3usJ0uPlhgMlHFcan6pWWk/P7xpngh5Qi34xLZ9S0LZEYtq1A9gjRcSMFzgK
	CgCaC4jyVy4XXk9gAJm1zI64kUsa3ljqqrAZDHQ7n6AAb+2NbgZyIiXVzaKvHD1VNzBFBy
	u/tRyIwc+HdXP1qaDttbLb46+7kYkUA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AYrgR31T;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lianux.mm@gmail.com designates 74.125.82.52 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2082183c88.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192125; x=1796796925; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=AYrgR31TLNCXe94BNHQCD7fjmvmK1OSIjNXl6F03+mwt3wjyAi5teFcjkDTuYprQn/
         pzEGUo6ccdKD0CkiGXaU2E5lThVdY9uhBI1SyOF5cTIm3236AYeEsLhykc4xDY4OxH02
         boMpmwUz/P+OgcCELa7fL46ZK2623nysNpGbn1vwB5nzxH/RNjEkKKCFO3TPRHlyZAwJ
         ET0qo9sopn83aB7tVLNaWgMAMIhxpEdDAhLJilQpidcc8GXzueSM4RRMumCQayYomQs5
         o9RuONgB6gCOJ78mgDSIUEeFat/fhfPYrJKlYThUm/iPhtRZ+RbXGuImOqft7IBRIr3s
         n9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192125; x=1796796925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=iFrHQtI0p3DKMvSVnwwxobfLls1ACnkNcyzynePd7ufuslWQAiqp77lh21GxhLt8Vb
         0jZ/Y4X9hk07FXhaSiGX0kibAvi5OIiCVYOl9xD45DDZB6SmtWbDeU5e2gaJJKqqOGmp
         en3y5nQs3tQgPRv805sMWQd75z1bbIVX2+scWj3Y2F8kg7TsvTZVKkYtxJQFA0LYTt+f
         ub38WLCuKhgxneahDl3J/Vb/4xKA8LVCuQpNaXetv4nGCCH10w+UYudbh8IF4Tw5Y9M6
         4c1ZQNq71dRg+13djg7F3GiOebN7lQwkMe7XXyBZB47s4m2xzpZKkypuQAq20KSP8cLK
         Y7cw==
X-Gm-Message-State: APuU4Z8dmvX4Qui3QokCW4t00BHe8Lh1K+3PsFRzyOM6EQ4C1AVReiEw
	p9JxDOlN87+lsRRfzUZrv21Hw+ywb5ALDgvYLEtQIi1+W/tdSzrr41fa
X-Gm-Gg: AZFdTZevZ/ocr9fxMzyD3d7f0ncpqRgyLOv283QVzyeMA7HqQIG1JBM8BXC/nXzbbzA
	DLYwSjfbBdxOgcB2D7+atu0qJNloc8GWvO9wwNwtPxWtXJDhAPLO/s0035chezwQkdPB2/89Q9N
	VHC9dgtBdY+D5Psy7frOjraB5UEKDpMnoWkVQHWuZN00JmVrqfU7hEHWlRaIqBMaVYBrL7JHM6/
	QfUj7DOMHEAXJjSX7mQFAzUrGBz2NS6atYAfvtLayKlwMVrIvmsb4v47acsvkw1LoAtUiN5SE2r
	+DZvZhxKaZTyAQA5Cu1JES2t2xNwWLOqdcbu4Xopk3MjDQEMxOssE6qa5xtPtHYSXVTAySjxzq1
	+C0eHnaQ36S82Ku+wXt2xnCOk0QGjQsgu8PvzMflk4mkd+M/p0I94OXcmroxO/YaaxLnla9oP1v
	czgiYXbg1MnqV4FAJUvrTg5ijRrkCLy+1+yw5TBk/oXXwZ/cIS8Um/C697YkhoZJOUrs6dxwbJi
	O/tyx4wDbbaMxsA0fRy+pfZ2kEVNGpGG0DEWUs0LqOGbtFfji3Ny4Gev5+KPYogIyyS9lbD6I69
	rnpWZBUBO8BP044306KcgA3f0YvDMPMvO0GojV40
X-Received: by 2002:a05:7022:3f0d:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5568f03b6mr41492952c88.31.1796192124800;
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
Received: from localhost.localdomain ([204.13.155.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm93006059c88.10.2026.12.01.22.15.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Chris Li <chrisl@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v5 00/19] mm/swap: introduce priority queues for swap device allocation
Date: Wed,  2 Dec 2026 14:14:54 +0800
Message-ID: <20261202061502.89284-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
References: <cover.1795439990.git.lianux.mm@gmail.com> <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: b9yuodz9c4thpz47ccccukbtqowhncjr
X-Rspamd-Queue-Id: 2AF2180007
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796192126-253852
X-HE-Meta: U2FsdGVkX1+p8B2b1iE642Vwyd6SwwK0gfC39RKub/3TQX0Phx8E6QKE0wHw9TIcEhhOhVkKEsQk64g8MEnlS5jvjE6d5Gbm+EoHAHwY+IjoO5Kz835OwHo578BrAYRjT+49mjF/43e9dWDsC0bmEFhTpKUqUfdZxIgwVveomfui6vLqyQkZ9sCrc8nPyyaST0KaQqGMuAwzKRYP9aJZdQtUFJIraeYA5/spR9i7Ev250myFdLOvBRGPNzf3MZuTx//xjUZue3W5/cMes9xwdcMWVQN/SxCEL8KAx587Pl+IK2FR9ncdBkJMrmBsyF4ztaku9YtKkVDoz7L90osTnY9q3bOZwPkW4ksjrOuch/MrbKb53P9kTLcRXGkzalDJqMveM8QW7fWL6yBqTN5CNmNPVl4yg5Do5tHHCvYvITu8U6UJPHvW+RKG9gWauCyg1TjGtYWayvtYFZp9+aYVWMQy+gIcQF3kV4LcnqT+p+EgRlEF/InxmB0qxyaO/Vh3Yz6WJrgzpFxHVHUIH5gvUK08CQapgjYTwikWumfNeLwLsVGOaOy9OW8XtiCLTJlEvIs7Gwm4J/gJvm/EvVkk00zePiYk+ZnIeoFkEI0mpYsRd/vl5t9i0Pgfjbduo1abg96gHExLRECCFPKD2na5yg2dsCypYk+rUyB+HJrqdbnclvivQL6TluHy1GCr4XzT2YQRUO8KZR6FWjH8A9FT+2c/t2c9KiOxPck3v7UVV5c08TyQ6r6B3LrbgW8KXq1Dypnv2A5nhQyjUttv7FTHSozAmBD1RaJtLkyok3HTKtduNSaGjeGW51yeHTliFFywH74emuRbVEG5g7oGFu8jqR8Xla03qk1S8urNTBud3g00EuLKX9orsl5RRiQ/k8uHvX8VzEOZHFc1+UTqWfAxOySUs+mAccTvU1KklX2mNkPXgyFJxfNKV0St2kdvJnwRhqk/2KYhDA6pGKy3N26
 UISZEPmt
 cow0kxvpgVxpyZTAQ9mE2dQUHjBds9gQdTL8GJyq/u6C8BP7SgWtBJZjDYhnLrQWB1ON7zvUFHGjVpMi3Padzsiep2jBLRpN+w2wHpkW2iZoaV8gehDFLO8v1UKjOyOdSrchyzVoCUxPzRuvTa/6pOa+hogmLOHZcVpjO/p5FF+PkexeOe+hjBJs6VrDN4UucDcFykpCa5FBSi91pyUk1Hs+/ClH4PB8J99lq2MH8Mbqy3EywmszTyLJctf1HEuFLEj6hRRwzWypiZAq8eqmKOsXWiaa3G8B3T1ZU7zFm7BXrwehola1zIxyi+7whlZ7OMYsFc+oyEIGK1CD9KbJHuicrcF87f414lCfRUE7urzOT+T3gYUeVDcd4NLUKntkkKhG5ny9OxIy+eO96Z/N66y1XXuO1FnrAMW9gO+bfmgL9QhrgSa45b0sqLehnONSy62AnSRaoXC2DlzE/cLrzXaZ8GHm3T31D2wGcOqAcV+qOd9H2VfG/FKXMJk0PMRgH3nK5GAJrw/O2hl066jPf0ohdlCoPlaf5F9q2mp5fbLVrHKo4MBNMoMkmo0z8QBNOV4Pj8UmyFFZhGnpd1yaPOfxnHu+L1NAT7ddMTP+zkJHuyORhrx6gZ7Fm1zzQ04M6NrXITLzHZ+3mtZNlcMorNjBCNDUst8NdZBtn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 08:50:32 -0800 Chris Li <chrisl@kernel.org> wrote:

> 1. Replace the two-level structure with a single, statically
> allocated, priority-sorted array of swap devices.

Thanks, Chris. I really like the idea of a flat, priority-sorted array
with per-CPU rotation. I'll implement that in v6 and work in your other
suggestions as well.

Lian

