Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FAA9606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5XEK3yS
Received: by kanga.kvack.org (Postfix)
	id 18A4B6B05D1; Sat, 19 Dec 2026 08:09:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 161C36B05E6; Sat, 19 Dec 2026 08:09:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09FC86B05E7; Sat, 19 Dec 2026 08:09:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 88FC56B05D1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:09:39 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0D152A0CA5
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:09:39 +0000 (UTC)
X-FDA: 85560764478.22.55F0A10
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6194F10000F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:09:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P5XEK3yS;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685777;
	b=GgXuI4ir/zXCECLGIz827+d3bMzRJM0NhzhVrv5sPR1C85/o3vEqzc+ClmGNbmgQNVjphW
	E+pbqAr+FkRv8wPeOEyHd+uD0kyXd5SumYB6gWDYuA5S/QF+Y6ogpXIQ4E92hJGTv540Nu
	moVdiQEsu+PgOCPsUl8uN8yOWinZrd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685777;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=;
	b=D0eTYWo2kKpxx9SL30ZAkMRPQPsg+2yiKMkGGSzD4g0nFV31CIe7ijIlIycv4Hk1RCPoxR
	DhVYWwObCJbRZaUE3OCMZzIhgfuyr4Q3AABuNa+yWYhWzsjIUfcFv3ZHL4G0wM1rXmxK5c
	BCD1LiMFO4MWgSaYfnoC8nPNy+R4yhM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P5XEK3yS;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAC05605ED;
	Sat, 19 Dec 2026 13:09:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D931F000D9;
	Sat, 19 Dec 2026 13:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685776;
	bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P5XEK3yS6RbzbVpT9E1iOy+E528GiHtKPsEwYe1vWEDU9P+vhtNUqALAepUJEIlED
	 Y2p+RCPpX8ZJbTPfbPlMMOGXZmyQBioQ/VYDMB+Qy8HQFGD1E8WQz1err3TCAB4rwL
	 ZWo5zPZQq5KKNykZaMfJin7sj+GtgZ32nu4RT9tx13RWuY930jF4xG/AlyT11iWqTm
	 q03oPzXPtF6vIIFdzNM2H7fnQu9RI0rvPsMOvj4oAreeTHOAKhM/+Um+CRBGPDNpJ0
	 jCkg+KET8Haf/n5LdoZuTNhUPLA26BkpBbxslZxodbUExbvF/Bq2a+4E53Gca4b+PH
	 QEI9wYyI/T7dA==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s vector
Date: Sat, 19 Dec 2026 14:09:26 +0100
Message-ID: <20261219-tonstudio-vorhaben-anfahren-df18349b4360@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278592@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org> <sashiko-outbox-278592@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=895; i=brauner@kernel.org; h=from:subject:message-id; bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIHydRaIMHQDz3RjESzqrdEgk/PkshJCg66e 0kw8yQ0EqaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCBwAKCRCOsFbVPuyx LZekD/9wTIpA08ajBxVjbmymrHeLJiXgRu3tYuRxFxDSPkPX3RsTwPgvz1fbzzZvstNnEhIx/ik BDD5OOoH2s9bRKcNY3C5kGRImhOUE9nvubI1zuK7igFSh1LM3gdPlH91eDUOKqTv10UGBm5q4fA FAdjyXqF5ySCUSgjSIl30xdMK1QkS2yhzLq05rH5dd6vVZf7hzlqlnavTT36ihA1bt4EU0J5Rju 0aszbVWcrC3oT4XZ2680tUfk0yjs0W30VDzT/LUqxAOQW2tvMfwHs6uKweNAhEUy7K+obbcIAHv U/Vkmko/+Qaw5BwtnDTb17UH3YYzK35Fjfa4U2XmTYKMFhkmLal7PD+Gh9z6TZVRNkNBwYLx84o 8OmUi9hlPUS89ZfmEULEOLEG2neywvd3h0UZ+FNANO9fWuLjdG8KOxw8uwC5E1duI6fhcJFe659 GSl4Pvtcc+DSO+qLqD1TYNbh6TBJr1aymV8LceIW24TaA9j/hmCUFKazyu8ZGx7jB1galulyu2v a/8YJ7xJsy8DKHegERIybqsaX+S5x2XAiIkZsyVWpqo1UJ2AMI8gScwN2BDg5IdA5y3Gqh3Zow0 hsfOdYe8ZuTfs6ClojTN/rjs+2xA8GfktsYZK7KDwKFnG4MRANbnE0xv2SGyTL2MCZR7U11kVWJ vqX
 KCvPGNcn
 jsJQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9ugx7f74ir1rd96zmfj8at38kagggbqk
X-Rspam-User:
X-Rspamd-Queue-Id: 6194F10000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685777-231721
X-HE-Meta: U2FsdGVkX1/jNmtykqXj3AEVGy5dSPAaUJ83f0IJ2AX5q1e6B1JM72nSsJnBo3xMOZ/TWjUIOhOdt6aOc3PbylwPr/dZfvQgAjFPaLJXeFRqWnzSpv29Wkc1uVpG7W+5gNpfkFpP5ly16aDI/DTkFtHyqfI3U8FdTlHGQFfaaNS5eUIjPY3okKCSz5O6wNRFa0tcUCgLU+Op3/gcU/iYlcVgDLu/fqF4M4jtca8Rtu5sEOqYp2qyewI2bwztnUQ5d6vK2oLHra9laIICUxGGSsmsh81JkcZZIP1vKrr9I71l2i1FfGMK9yQ2z7xPQ+TNMvyZnulhBtXC99zmeU8K3QNFAoYPdkRKUm/XlU8KTN/sXI6ydHW7FS4kxbCO1yZSrOfDuNYNhCHwMCRYZCt95zt+ZTKKtIc8y0ecSCxa0inFQYEJ3PB6oaED3N956bBNuRs9kWmooKnzOmMJtER+7Ce5hbwEPb/jdmtLZijDw5r5X9a3FO+++4iiv3Gly5jhnLrTx5xc3qH4tidoYPlWE/s2DUL2X2IQG+R/bGPchqZH4iWAzqLpM+6IWci8y9Rs+bWTCL6qJJEoXucZO6vurjKNCMa1TBiw5BWzY49uhNLV0DU36fr3C9+DAhzopadiA31LeiD0lfISzUtTh7c4pYX05sItN7RpDHXlMUJA023vVp8pHU3BpZ42GCe3UpbzOwcIl4khcaZ+MbWQ4OmWGDdXPQMAQ3m88cru/0vsh/VzKdIo3mnnZ6DGHyU9JQwWXtcSOPMRgjOeU1R6O5gSWVU/xhnALlB85eoun5/hOBEQnqJW63iIk5DbZ/wqBBIBkOY/UwZMwOPHXgln9qo8yXh9mtlY6oNZq/3hBnczVa4U1AS+Nhz+p2kEpiY0fcJs6Yc+pOfjKiBpa8rJRn9Oz4Kvm5P2NBoVpvIi1U65EHX3L999dTDuRf498n+K3XZOJBymWG9RWQlzCLrLXYy
 uLt14W9T
 OdwccsJRVvqanL41+/Qv/Ju86GtltRC09fTIvLKiQmo/Y4D2QsVELcmaJR9jCVGDqtPg/Bur/Cc1uZpP2gD3soDzBlRGRWwWbjN92ipE4a2lWje7WtPP8FFXRBdZrUZY+DhG7Q/IMaFHK/O1X7Q16cJuNE/5hUtqtcVtaSeIf7UhOJ2VlmXuopYbNUjB5QcBWaZIrHD3Zp/2airGwRkc+vCd0Dlvs8OlpUWUtLQ1PPu6/diiADSUXLsTe7yNDp0Mlz9/++Sx0ZQ7Alo6b5BrDfhO9XBhCWSBX6ie1Q5We2BSGGQmQLceKUbG821ALlvbtZlpjy/pHLem2EHTWLUxscqCi8Ebv0zIxAqE+hQPVm1+AqapSizAG2oIBZhci5S18wRJ6xnpLyEJD1jJSajXufLnUxJxl/uFb4l9Qt5LGCCgo5QKhw9tgNtGHm4/2SQFKJH3r7IgihrZhNO9meRt9QWs1V9vaFglAhJKZCLg1LW3k3sM9bVHnRDGh+ayvNO/q43K4WURriDuavMS7ni7YsFr9GJyh1GSDxlL2+HrcBZ0gjjo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:55:47PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does reading pipe->ring_size here defeat the stack fast path for private
> pipes?

Right, I'll use max_usage for the private pipe.

> [Severity: Low]
> Can this lockless READ_ONCE(pipe->ring_size) race with pipe_resize_ring()?

Yes, I'll make the store a WRITE_ONCE().

> [Severity: Medium]
> Won't capping nbufs to PIPE_HOLD_BUFS multiply O_SYNC flushes and serialize
> O_DIRECT writes on pipes larger than 1 MiB?

Yes, that's intended. Pipes that big need CAP_SYS_RESOURCE or a raised
pipe-max-size.

> [Severity: Medium]
> Can splitting a splice across multiple write_iter() calls regress O_DIRECT
> and kernfs/sysctl targets?

splice() never promised a single ->write_iter() call. And this only
happens with pipes bigger than 1MB or if the pipe grows during the
splice.

