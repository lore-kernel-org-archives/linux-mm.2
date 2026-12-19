Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6524606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq78NnY/
Received: by kanga.kvack.org (Postfix)
	id ADCFF6B05B0; Sat, 19 Dec 2026 07:54:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB49A6B05B1; Sat, 19 Dec 2026 07:54:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CB426B05B5; Sat, 19 Dec 2026 07:54:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4175C6B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:54:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B86901A0CE7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:54:10 +0000 (UTC)
X-FDA: 85560725460.13.CDA282C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1759E140010
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:54:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Eq78NnY/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684849;
	b=hVtd/artA6XbrCIM5WcANV0aMJUS/6aZtWCi/7nTayJpMPp37xEGrhfBgh3i4zH93OJuED
	0EcowHCuuw5qoAjctNM+Pp01ryMSunkvHpg0oAYuHZtNcL40HKgKHKcbn6QaIo1kYiopnB
	5yaSKk/LAerCJpliTtQAat2OCE86/ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=;
	b=7QLRF7lefwBUZg8Xgcp6NpVy4jsWiKAgHXAoJnctA2KMapArNfC2qwN3xp2J0kfG5HuDQc
	YnNBpIUQBkH3akuHt+YxfKgyFOKYgTAuRyQVz3f/krOztMh/kUpY8OT9k+LpebGNU8DFJT
	xC7F3TE7Lv1cRKjbbNQ80o8JjnxMxMs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Eq78NnY/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBFAE60222;
	Sat, 19 Dec 2026 12:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C281F000D9;
	Sat, 19 Dec 2026 12:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684847;
	bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eq78NnY/9GaKT/+mS73jTI/58w4tVvl4YJGv+Zmy9kbjdR9J0Bgll+uHKKd8HAgv5
	 Dq2+75FH0UjU1UdC+NxSv5KvwybsYQ5ETPrE63RnsiphwRq2B7/Y57Kqh9M2vh2UzQ
	 MH9tj4fMU2ckrRSU/OXn7ZH/iExZ1Qr4HYFkLZU9Qv78FM1hLiCx6BXwXEFQAYMaVe
	 k9haUYGVNrgU7qiKsnix5OajxXp5ExqU10jg3eeNy52fokbNlR6U4AYelWrWwRbtcX
	 bh+OIDll5Ed2nYIgwMlodljlpTTWq2t3Gc2h+c4ii05WJVNNozzdvwx1zrhyeTQCHn
	 wlpYfC/Y2zo9w==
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
Subject: Re: [PATCH RFC 02/83] net/smc: don't reuse a receive buffer that a pipe still points into
Date: Sat, 19 Dec 2026 13:53:56 +0100
Message-ID: <20261219-unwetter-monument-chemie-a004561680e7@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278551@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org> <sashiko-outbox-278551@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=658; i=brauner@kernel.org; h=from:subject:message-id; bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn5m9UCZnawueXbJeqoDhsI7YE+MXQNGnYU7m kAf0J/7iOuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+ZgAKCRCOsFbVPuyx Lf49D/0ZkhtUMNVPtIh7W/y8mqZd3gySxtKBE8luS5RvMD2nTmWtxrabuTN8510BxjYOMfi+RMf JK+gwYeLHbacHA57KqA6P9bqgV/NmeKZnrNciM+ZqoLZMBxgdsLrqis0g73nbW2QoaG0jJJg0Km GWWMULB0WaMRX9+IeWf/onDfFw2xgKKPKrmm5v2UE+HUnsd9hr1m6qq3d4lQs+IbvDjQxFTzLgz ZHJURVIwkWH4/Rl6aHVXMZyvPvRPO9kxcGrv0kbrE4BG40H686+MxgL34yoNN6BFm4Jn3uR2mt7 H78VZrg/ic3UxsJ7gAw2XdtF47hwjiHRzcQk5sQ+4JDwcrOLGRBChvo5wzPMB7YxAEFuXSLo9HP bCP1aLnmXaGgOB3KiTlxQx7vYfBu2NX1wvULEr7yNWfA7O9Y0aV6KEpWZXzJWoV3wbTgvHd0622 UmAPoRvwgI5RrbxziLVI2HixFpVqr1kvW8fZBtzwRvPz8zGMNqKXrWPt8t6zizWreL1JxH7+Prf xgefM17eRKd9HyflDmleAEqKNI4quBXtiatj7jOUG9qBzZvB2cS959b+ca3RNbDi35mDAbtxW4+ FJukkvJSfmA2+CxOXWAr2xtPAGBzVtIsSLGI2V6gDblqdn4AoBWTCLMkcznre54Sv379FyRkAU/ T4n
 1fSAWZoC
 e2xQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1759E140010
X-Stat-Signature: 71esztowqaqqwjxotooisnrcn1yq93n8
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797684848-403793
X-HE-Meta: U2FsdGVkX18e22wuAURw32P3McVctl6DIQtl041DXrAYhYwivPtXtob+lKKyij5YMLjGEOOGDVdZjaJsNcolf+jIM8ozHzmddlcUeZOhwtFYoX6EqJ5FtynpqBOelz45jJwwc5o6ijF3Dv66yU883bsvYgAGytjxFNsnDI/wRldQiGucy6XVHGlh4CXqly7gOWBLQBrLqWc/yxe2NXO8c2kQ7AugVy+7OaX0PF1Kzp/we0Wq+f2LnUGyuRwvQVuGGz/e1dOpHxqmGilnMYoLJyUx92TWN41Bhmeaadfe/F5FrYXvcsKaIL+CtOSbzMtySIsfwS+qkIHi0rF2fXmehuwldLv0W+DAPTAie+691CReKV7unageRBamAMksWQoHnPHOQTEnZ+RN07KTuD5XMw+zhHqQwv98wtvGaReHHhgj9FUnmdnqnQFguYo58KjLCyxOBKkfnB3bF5Sx/hdX/zcKYY+zVrtW7hVN5vcjCsVwUMTuAZ8p81IFPZIpuN3yab9iDbtYgLlFO22ftOACh7pqpDUkFJDBgAq8KSnpA9lhFjQO4spuoOkZSiXRkRYNJfV3SSJXlVACj5lh6b0i2GDSoXZ2WtNTGlJxU9lspRx1UDQemmBkyXqQall40rvL/ct9yYeNIXxi6L0zqSLvbXLkSsyUVXI3OnCFeF7eG/sNGVa7+gSwnAqSYB+l/qoIc7yH5ox3czP44NRZJV2RaJgwt1eQWyAhjzHhyVcLhvA32avHwrI4OHTCAvNnDMEItdKoqhc/NO0ZyTXpHgcX0k6WB40POeaTQyh/JFgg15pbUpsMxhlhpzE+KTEO6+G4jYjixO1B5v4gywteOXJyoJ9lDeyiBcEjLoyd8sTz6ghcr6E/TJJsmXiEOLWk1Iaab0dwGuEhAO1yjeFb1E1rCX74YFP4i8otwVOIJE2F3cQpw5yCyxp83h8kj4UARD1yWphg/AwcCEnWO6l7dFz
 TXqpVNys
 D6Glh4Wjpqq+8tW3jw6KfEvYExpjeQvclDbNNyINjf+dshZa1UoSgVfQ3tZj77w1EUmBWWgUubtgDKQDxaf8ngJFKEz3+XCk4NnW31bLuSq5akQ9/cmvy5MDxinKkewRegMEv8hFYRUzhPQDM4vd+DT4jSnG9OS7twt3mTT8zebGYKWnoTSUSv44DeHPLqhKLONaofdyAuuOaXfHLnj0/PYfaVyX4DDkmFblNJV79HapKG4hoMZL8TndYdTE+7R1wz08WgrL1ph2nLkbr2nbifYtyVSxhNZSo5dGzg1dC62t7e//ZK1ROT0CDbws0FbhYBfwI9xSoLKpV6nrhOzcRVKQV8dzaDtTUesaWszCVL36mkreFRmCWaBuCx6vNilqx/g/GBcVH4yJOZSQmbnchp0vSyswZiToMi0zGzac2ViByLor+dhAMhrvNRbD38MeDluYZAXyDsUowkpvZFnki7kkPVX/qCEwRhQSI7eeHRJ+x6UmB2njoJJYq8f1fl3a/Ak4A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:41:21PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can smc_buf_discard() race with smcr_link_clear() and cause an RDMA
> protection domain use-after-free or NULL pointer dereference?

This is correct. I'll fold that fix in.

> [Severity: High]
> Can smc_buf_discard() let an unprivileged user pin unbounded un-accounted RMB
> folios until host OOM?

Yes, the whole buffer stays pinned until the pipe is read. But that needs a
change by SMC maintainers. The obvious is to keep the buffer around until the
pipe is done with it and reuse it then. But that's more than a stable fix and
can be done later.

