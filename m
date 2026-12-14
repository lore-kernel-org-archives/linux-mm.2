Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA6DD606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7IInx/5
Received: by kanga.kvack.org (Postfix)
	id 9B30C6B05B6; Mon, 14 Dec 2026 15:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98AF36B05B7; Mon, 14 Dec 2026 15:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A7E46B05B8; Mon, 14 Dec 2026 15:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 62D2C6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:34 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5CDF680EAA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:33 +0000 (UTC)
X-FDA: 85543678626.10.6CFC814
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id ACCE620019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K7IInx/5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278971;
	b=0fzewScyq5wB5mOmaSSqoCnbECX47TnZ2POrx2IYNxKQvbm5X0x1/vadSPP6JIRpCs8n6O
	UF74l7mzdMtqWqXcEuG+MMYldmgEfnHv4eTpLEoHiE0DtGryHTtGe7kk56BBafgPJdCvPb
	DxCRsesuVGjxhUXo0FFo1DuoJUyb/rE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nWDil8yCaVatx/s1pvVk4AdzQ7ZjhvjDhebNRbiCwHE=;
	b=6OdMA6qiYJyYchVRemNbKm3VK+wgEWOiEkz6bGK29VfLpsu9IqgY42gLI0dTUENvcUHQlw
	S/7t7yMyqdXlDN4dRq+zOUND0IZiR/E6veO90QwYdbhQgbB5SmZS2Ambp5Dwxkys9wjrAi
	LVifitnlXg89dvc6a+ozhBof9gKGKww=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K7IInx/5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BFC760E56;
	Mon, 14 Dec 2026 20:09:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7991F01566;
	Mon, 14 Dec 2026 20:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278971;
	bh=nWDil8yCaVatx/s1pvVk4AdzQ7ZjhvjDhebNRbiCwHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K7IInx/5as8N5cfVHn8v/p+PKcFXeijwFEIyTjUsraVAagHVyWwNaftLcYeNTJnOo
	 DJfTi22F02WCdYJ2r/HFglCnU0C/sERIrHzVNNPia2fS+HGQhBpzbSKSWo2q/Hniyh
	 nruZyOHLj6wFWk+YDmtThlXsWkNVkax3Fiy7ViRvVGR1bm18xg9Y2WVSBPcaAj4YP9
	 cfv5CI9+PgniAytCcWClO4kxIaK1+/zZv9PYkrYEIq8ESlbo73xT3kL1W1Hi4aOxLp
	 G7zJtiw9BeT+vmohUn6cQvTssCaANpSI+p7fXcA/eZJzrbYu44iLUBLm2oreFt23UH
	 oQEs6dZucCq8Q==
From: Sasha Levin <sashal@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org,
	Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Date: Mon, 14 Dec 2026 15:09:12 -0500
Message-ID: <2026-12-14-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAQSUMuGCka6DRn@kernel.org>
References: <ayAQSUMuGCka6DRn@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: zhrhgyoxoyrmkqiiuamqz65qciwq6by5
X-Rspamd-Queue-Id: ACCE620019
X-HE-Tag: 1797278971-13065
X-HE-Meta: U2FsdGVkX197ehOv1ZQo/3cHoDEFBjURMfksiIsgfeHH1f67D7Lhn0Y3CDTY00LVFlGxV2ZSMuD8ARn+rLo+6Cb4jOYDc6azJmCh+5tzeYlQbTGqCyJpcjTxcL87E/yGOfg+pJ+UZMQYS+/GGkSe2THHeELWxX0JuRf28PT5OxHBMX4hfYl7JvMeZMTsUe0cm2jjzjxrAx1yF9w4XYpLGVImwuSXgEO+7rTfDPjUnCm59eeJK0rvX//4baT+TELfCc+3+e8P1ef4J6sl4NSiIt26qEwoZ+cCX1QyV1TKu5i+G3sG6bCKCyevpUmGEdVRbiEpHr+a9pAZnQE8RIKXwegWjzXq+WcUW007CqsU3ItDpg+a0cz6AMNcNRV+k27I/yZTIcz70GrLKLkyFvtkT1CGLK9aaHkB8AqXBEg66HJlZqUk20oP0Sielh4EEp4UnbsyBBlcrUcvkH/pXkxUP02xImMg/SXVg9YaNVq0QOIVcCs+ex0Y+fAQV7UOqvOz5dspMl3eFr1fQEIQ4q3SMnzNrS3HKx+KapC/4o9+x4/ThzeGAwtdwtgE8xV6u3hgfFUKnWh0b6D9VCtacafdjTe1qO3QzVflQgxsAegsyh/9Lraz3b1dyg6soUMc8IsnZPlwsDKIwnZXjyLVTJemb2yj1WqbbFpE+++sOaQ6wJvSsLVxnfHD+Om+5mCEwbjJzBHJTHrGiVNFzw9DYf5/RSvsFXGW6bwvLDIb0p/fNagCAi5era8RJF1hlcPUV8HXq0XQmf5cDXF3tcrGS6RClng+jDrRP10n/rEhYdwghO8B4jBIMPpwlHNGKdz9LRXMm8AaeHcWM3hKu59842ULBB4ucDauUHIM/W830DIiMaBGgDgY0bPUSyYjOfu1FeR5+XEtyPc8Evrq67qPJ1/6ygDTCw4TvJh6U6yT/tp7sQ75H+QgU6ZjA/MhV1FxrNg5kqq6EXdZU0zYEvDizgB
 UdR9yGFn
 kJMV7WD4BcqKVOvscvlTb2RC5077izx20CMaBF13gJepJM1HMYwIJ3fejhsVs3bHE4N6ROfhrxJyVl08uZV58Qm1MHpM6EAD6tIfXR+zzd2rnEhA5nKQO7UnAdJ9j0i5PeAcK53Etx0soNPkh6tsHCDKMo+ZabsPTlI6lHD2ctc0VnoRwUZqrsXqIZtVOKzUvwOqZQ48rA0KOwDOM+A2gTlLmVjHmJ113CyskYsJYQv8QaBh8u1uolcaD9Y+mMojdyaJ2tcv//lSGrhwB6ty58ZhycutuaLBy3SaexLYQjekQzKjndPZf2ZgeIvryieZWq6s/0pda+At9jRUhIFDUSDHCDHJ95Ew0GFO+/VF8/k+wNi5ztNCcjzy8j6Yd9prO42WcPrwW3PyBoxOZfbXP7OKs/Wa3pFOZpuuHC0LpWAa7kowv7nh4xY/7QtojzhC7Q9iIu0tA/ceGF8pL9vXN8pmSqh6Ok/l8aT45nAR3VoVs05Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

With Mike's ack, queued for 7.3, thanks.

-- 
Thanks,
Sasha

