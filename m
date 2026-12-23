Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D871606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 07:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/+SjPTW
Received: by kanga.kvack.org (Postfix)
	id DB6786B05B2; Wed, 23 Dec 2026 02:24:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D40006B05B3; Wed, 23 Dec 2026 02:24:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2E7C6B05B4; Wed, 23 Dec 2026 02:24:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 581D56B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:24:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CFFD98038F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:24:02 +0000 (UTC)
X-FDA: 85574408724.20.5A2CD03
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id DE8324000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:24:00 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/+SjPTW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798010641;
	b=0ik5vUJ+r0pouDqvH2YSbi+dfHYv9+URs8P5ur3b+AlohfD23mYuO2X5/t19Z6JcwSv5mx
	6uuhMBkXIctFafKGRj4h50Q/Fh3a2RHhjXStZlH1Tp8QFZkiRyrDGIL7PkplgYNwAuE82j
	vFrT30RKcSupvLYdQdkkE3iPsgS3e90=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798010641;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I7bWUFcFg0ZYcpFcIqEwzViZVU3bXv4j1j6MOdeWV0I=;
	b=7h+QZmnvPZSiYVYKSLB34bfdbL0RQkv0+WTSNMYL0lXSIdxu6bsbZDFZfzK3S03Yj2wbBp
	bgNU1rHenTMfw1+bllnavabiYZJhQu7/6dFPNDO1a3jSstYYaVR56VtkSJah+VlicTK4B8
	AmngNE44XDi4FICd3cn+6Vz4an8ZBHo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/+SjPTW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0880960CFA;
	Wed, 23 Dec 2026 07:24:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593AE1F000D9;
	Wed, 23 Dec 2026 07:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010639;
	bh=I7bWUFcFg0ZYcpFcIqEwzViZVU3bXv4j1j6MOdeWV0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/+SjPTWMp5CuDX7sYnmG5uFSo54IXmWjDeJmYDrTOj6r3ssREkLDaEMeQOCVi69X
	 5OU+kgzR8OZC3nrtbwC5Is4Hsg2yXyq31lYNlwCY3aTyhGsx2If6gALbljY0CXoVx/
	 EiPD1sTCzTc80Y7tX/wOeM5z2jyno3xv4IzTKKOJ/zk8jYmub7apoi63chGBscYFho
	 0XWygUJAzmhXewvRgI8j15WE0lPF+KJ1bqVkYdrvbWohkpZcpWyBFlwfCCnq5X820F
	 ifIklFFgJnfWbem+HEIn2CDYZcoLGIT+P/ClWqyMAvwp18Qwmn09jDkB0cqLYPI/F/
	 ga0T2J+qTMz8w==
From: SJ Park <sj@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Lorenz Barta <lorenz.b.barta@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 23:23:46 -0800
Message-ID: <20261223072347.65676-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <eb774f10-e148-4102-9d2a-466c2a04a79f@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yuzinad33etn9mmhr417t9zs4r535ohk
X-Rspamd-Queue-Id: DE8324000A
X-HE-Tag: 1798010640-888327
X-HE-Meta: U2FsdGVkX1/TcfYJN4xfNsvqt+E/JuiZK55iJNsVLlKEVDohzpFAss7ddtauBejzh0WHgdWSqW02vpIPW6/cUjCe4cHqDbv1mv30uM1bywZwE2T7YHIt5iQhDTBC8UGSVyqD4Ev4Def7FEsP732vygXPz05nzzZXDuQdXXg2/1rDpg3tiPu6UKbZh204Z10Szes0UWhVptB/aj8VUEC/c0HPBpkEKdLGv/sWY2qdtBvgkHYJogU+iGrkLvYWadrVkS82EG/MZbL8B6EJz3SfOKBhJhpET8+HQJUoiiB4rpPxUvE0y/wcZXFxwynDRlat1sfQAjKTTg0HKN1Z87ZF7xznBNFEKl76jYaxMJPtXoJQJg7tgzMBGQaCGHUQX1Xun9I+J2rKZMViBTVSoTjF6ZkgQBbmMuo6LR9GvccoD9cicb7y4pqmslQ6QDU8jErRVPH+JtNpfHrfzNosmoL1hLWaB0nY8Mjy7SQkpTQgrXbz5WfyUgoDVpa4e9l4CTgqg0eI0cEOJM8Bv9+DuYfDQKzD+aENIYpbwwdkLvgM84qQNZGshpwQilgEsWNhy04bQ0T3tMS9boPsUf1978gGmRT7OeZJf4nI9Uri9mbfzs6T7haZeh3wNQwsw931kzygpghRekUNiryXPVBwiO0p+vQpAb3zUhE1cBgUYDl3E7TKiuAkd2z/8cQiRm4sQCYazCU7BIFVab/Z4zm4pVicj03/cW3FeqQ6rL3kEzyb1MxzrFLiFB9yOA2iSNsjlIqdcEerv87XbK7/y/nRFXiCtSZsdwPUyif+ajqWrRCJamE5zWN7OCtUPDjnvSiri5RySLr365JUCbvpJamU/azehFNv/okuPaRlSJN9vUaActhdm2vM0jU5uI9Dkldpr/8tlEPMP9RQzgimCuMhcp0Wtw7XhM9wUZWRN6u8UBl/63ps7p3uU54v8eX/faQG77hn+9imeY3kzaYk3pVoDaa
 BTV4vK9l
 t4OJIlR52qqNZj1++ydFPYYEJ4G4Ba6Wql01c0fPpeg1peFOYn0UDtGxc3iSiDkrfGm8MN94UaPPJa0DH8IHawAyFLndLj9gDmF1BxCWO3DuMnVb0/GOHGmePCq+ClluzlQzNIE1pfPiVuH3DYiNnKCTNpRZta/W/IvdffTHeGXo553xth0i9HIxGbXNIk0mTYP8IVrKd0r6ajyspfr++bqIlNDmuRqb5nTEeohIJQV3lRoZlyzNJpOwLGy3nKgdcI6EPBlVgsFv9RbvrtdUIaPgXxpN4LZxtMzjZ8Tse2X679NbtqcpXzEJNqVhuto3MPMzBMTqVxxwQWAetqjseHGDnrt40jSyEavw+QTy7kMvwKgXpMXcHM7LlqTTAGP+btqx4dXO98/demaUDe/K3xP0c545S5vI73m959/seOJA4tMQTeP9HI5uxuXp8/Uxor/W+ykQ5SQIbfufb+pras6qcykrZzYF4aAMlw5hJMoA5T4I2hTDi57uf4KLdGDqwX2lazg6dnzeJ2CpadCFsAjwIAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 07:18:19 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/23/26 03:04, SJ Park wrote:
[...]
> > Reviewed-by: SJ Park <sj@kernel.org>
> 
> Yet it will be ignored during the holiday season:
> 
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
> 
> And so should you, because we don't want to encourage flooding us now with
> non-urgent stuff (and this one here has priority < 0 ) :)

Ack.  I will pause reviewing non-urgent patches until the end of the holiday
season.  Thank you for encouraging calm holidays for everyone, David.

Happy holidays!


Thanks,
SJ

[...]

