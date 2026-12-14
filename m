Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6CDF606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvNuTzMZ
Received: by kanga.kvack.org (Postfix)
	id 40E3F6B05B7; Mon, 14 Dec 2026 15:09:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E5FD6B05B8; Mon, 14 Dec 2026 15:09:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FBBB6B05B9; Mon, 14 Dec 2026 15:09:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D7576B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7F67B40E88
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:34 +0000 (UTC)
X-FDA: 85543678668.30.4E65B5A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id E8663120005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:32 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JvNuTzMZ;
	spf=pass (imf29.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278973;
	b=pbcFHzjRhXvGbI8g8MfUoViXlolT3aZS4+JxIwQxmwjD9SAEPm+kYUFBwVPcu2QFxb0qrF
	mu1X1NxGlLfugwfv35ZizfBPLhF6c3YDGEihPZIvdfPprYDH7CZcawG9zjBSiU2TjCMyBc
	YweHzNkyNIdBwrjPlFzoig16nCeUyEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73E6bbUDrqDEnlT1b/dtNmBAmBLiVkO4n0CeC0aNBFs=;
	b=6Ufs/1aVuP4xmjbV16hexDkNgxl2QYHqwsxVM+0c6i+QP5ojaUjrfx9aQBnEVV4ntv+/tp
	bN4HkzR7ydC6KHNXYnip9zy7vZ9O0KAmwtUGMCFcK63oSad9khyyI/RNXm4y3NNnM94bTV
	5kSJqzYNawRbAKcEcKch2uoz+lL6j2k=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JvNuTzMZ;
	spf=pass (imf29.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42BD943CD8;
	Mon, 14 Dec 2026 20:09:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452881F00936;
	Mon, 14 Dec 2026 20:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278972;
	bh=73E6bbUDrqDEnlT1b/dtNmBAmBLiVkO4n0CeC0aNBFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JvNuTzMZ9n2nK7uRSnLJ2iYhNhOf0mBIC2rqiRGKDJ4/XEqkWEF2SgmRHepvnC6Zx
	 ZfKtN81oK6+1TdJjfAvqUZ3fRnFug2g/yjXjDd6inM3GUJwMQzzJhytSQ5tuBiWDFC
	 HWR7j6zZP+K2wHYhYsW9OL9VvmVInkiR7pXW7O9Wp+ah/Fsmi18mCdM+TjczMpMHBM
	 YROIpIlg9OI0ZKHN1govKp20iGkkEfAo7R477H31S/C70qm87KUOUP5vACt7acOz1s
	 ust7oCAJQjRZnepDzzAp7DYzDTfD6w89q64c+5/9s+rdoEGjiJNYgIMcQKlZZ9+Z1+
	 X9nTJUREsZoTg==
From: Sasha Levin <sashal@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org,
	Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Date: Mon, 14 Dec 2026 15:09:13 -0500
Message-ID: <2026-12-14-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAQZp8EDf1S1dne@kernel.org>
References: <ayAQZp8EDf1S1dne@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E8663120005
X-Rspamd-Server: rspam03
X-Stat-Signature: omruww4xmt6ahsk9o9t6rbqjrkm8h3uy
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797278972-273959
X-HE-Meta: U2FsdGVkX1+4vg0HMFjaojkgOqYQWqvexTRUzHsuy+gJVSxh70l8DQejBzHy5JdNJIdE8N0dCRjpYXQdDSrygY+lG+1yRruWc40/TwdWvdDVdrHUnOghJtvYou5u7rOm6S+XCwWYfKG2KeBcuisk4M/UzCo/CZwdu62Em5vm1/D3EZoXpgpgMGPO3vhmpVX4EExdtQNaeQGo/ELJMIBSr1RrYXUlL6dt/ukh9ezFbVgeYsfV1ChoRqt93FjiYerynleYk6akPHhudNVfciaX5UaKu0mvHW4Em+Mq7zanzhoVIgGAbDI+089HvpcJ/0fqIR4p2wn4GaYFCV7mtSuCbKiaxLS4+uiKBnUFgim9TQ7SBJmBRN1dspIdeDVE6cwN49QusxELJial/TuvKV1YI5H8KLyS36fqxrNToplKr0nwdyvP6d4GrzI46vnDwW0fvrQ+RILDbtIg9Jz62Kdc/GtniB7TGTNFMAFlP1T5+BxyeOxkL0j6QQvGBZqG9eU08eUjjEkkoubaiU0OiwDzBrXOGaSfWBnzemHXv/LRI+cWuafARzN5MgXmVinT0rZPrUsmOifwrBALYlJfH2gSpakrrwkDjR7JRahmmq9iBY0Fa0cyG6Uzngj9iYkegDcUELsIvzmKirkqKzUdawh3dNy1kvE+OfWCiW5oScSTbH2MblZIv7Aa5fx9jv4CozNmtNRTB9XrEd1qLXMEGAEphqSMx02L0ZiQt4pUcZ/MDoVpaf09D3IH2+Nsgjv3oRil9Zc55F+7/U6c82uvL37JgipSzQWQw0PvekMIvazq4Dj4tveME5KOwK9gspGZhUUW6HwL12IW4QtttUkSFFuVRU5JjOnuXvsfl4uv2/3s/EqbOAUuHjb3TYoTtH8me4kvhm0QyBlcywHZoYZG9z7733Cztd9h1kphgkBfwKi1EicOamnzgwso0FyLhC/fzk0TiXig61UpJg/5qT21f+h
 48vwlxGg
 N3VvwFc3LQlwbc0LSh8mYQcNYUZVdqPJbWplTV9nNgXDRNnynpDH/5WRwJNeggJ5TL0DTMe67Vyltj/t0OntZx+XcVVw7ls3/DmLPm/G0UxdhYvhh+8lIQfpLc4rHHq2NoAXi+OUKM78lUnEs3XPb2rwnf0hDkfujhYkobqD1oaxhtHdJwOpmiuyPUnlpc477y1SBud4jlr/McyiHIKEq7C49d1qdPxE7CtqIbDLQPlg09lwN3lpu/z6+TfzvL9G92UD03YgySd6GvzmULvm7OV11NZDi9NG9pHA6c06F3krPbzjYUpH+jKg5kWHFkgAalKTzFzjYyOw9M6myX6VIIK980Zj2Pw3u2K9CdCf9fq7OF+9OaPQO+COJS6giMsH3C1Xcxtc36ocrkNaPnyILdFWrJyvzuIhYdG3MFV2nIpTaMdHxqJTAxSYswXHQJoZMmMZQN3oCmzr41e6WnHwX5nIkFb6ncJSojhmlIae/1jgAWAE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

With Mike's ack, queued for 6.18, thanks.

-- 
Thanks,
Sasha

