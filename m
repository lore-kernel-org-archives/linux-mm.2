Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A5CD606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d6TbBFvy
Received: by kanga.kvack.org (Postfix)
	id 5DC466B05B0; Mon,  7 Dec 2026 14:06:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B3806B05B1; Mon,  7 Dec 2026 14:06:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F1876B05C7; Mon,  7 Dec 2026 14:06:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2D11C6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:06:34 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 35F5E120A2D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:06:33 +0000 (UTC)
X-FDA: 85518118266.11.277DE79
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3678A12000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:06:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d6TbBFvy;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670391;
	b=JoOFD92fAR2XC9Q4CcfRZQhmwz9VEzCzJDzL+fXV+iSeMOwEZYiZoxHcPOFyLRpwbSqnnp
	hXopKFF7i+y8dVZq3LvSDMdiYc+gVSNCpiHeseUHuB+gIwI1jyexeAxTV9O1lS6NUc7LIw
	A7NGPTp1aEPnqIIHBS1bXKn7lweUsxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670391;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
	b=nVI6KuspU3neN21K5rIXzxic2gA2u1vvYQWYGSMEd6I+E6aBpm4yyIbrfq+7tXc1WBZgq0
	nfqI5YOTAQEvKDRc6C2aGA4ruwua0tEkvG6Povs/Ja1kqaEU7i4Xp7u8B/1S3h56JgMwxZ
	41TEO66axj9UQsIascoaEJgU/oToWwk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d6TbBFvy;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so2466197b3.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670390; x=1797275190; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=d6TbBFvyNgXk4a8mYmhf2wPWlpqYfCBbzrg8pXX/y1MbawMgXu5+QyOn4b3WdasJEC
         sBZiNf5AwUXI/Tt/PALJdX0GmwKG60E7dGTwjC3QpI2wXH85LrsJRoZe8hQtdFOjRihi
         HDhkBE+lIWHbmsqCwFKmfI0u/lkwmnGTZ0JCk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670390; x=1797275190;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=N2luvGxTQ7mS3Y+G/PUFRnjnw8LonPBmsAkHqj79mOLb798rMzUYN+1PQ2gA3BJiPK
         NL9aUMic4L8XJx9YgwlPoEQjhsgpix0ZA7Zw+y8Da2qCnuby+/xUyeymJjnrnkbfg/EY
         sOe+qAHv5lZlKiAXWzKaocvLuEbrRKmF9G+v77plfmRBMRJUXjpW5o+REJxIdkDPrHfg
         KeOioMD5D9KZM50R/YKSAWuCXWDCX6iaNcx4MdqJJhXcAMm5V5KiapUjyI7Ljnvi7kHH
         TLU8S4E/0oP+FEs0bdMNuNK3M38DZBnGNam96LlQS9rmJLI/4xGtOUfesOGsDGVO5Gvr
         PTBg==
X-Forwarded-Encrypted: i=1; AL+hErHXvb/DzohNSkI8MWwpWECFDFPTCEJTqhPz+PfYEpMQLxcgsj/fpWpZbCC8LkTosKcoq4eTR1JUGA==@kvack.org
X-Gm-Message-State: AB4q+uEwlJjK9HDal8ybBo0WxLXXf1YTOGGQ5NN8AkptG7SnNlHWQxll
	lpPj08BU4Qksl5wrKjgHkHMcIJZf/4d/c9xcaCrOduwjKEu8/324QpGvhzBsRQlOQlFyLEFI5AB
	GKyvRbRaN99yGqbI=
X-Gm-Gg: AZFdTZfBD49TCJuGZqJknr/6jqdNhQea9p5ihEDW5ImNiq93Cd+22Ayvr8WkZvpbe5h
	9RH1zbA2zevxfjenMTJHZ8raEDqh4owTdL4LvNeCo+l6gxWsnyazaJUiifDEmoENQXr42Zif/Va
	IFa/aTfFewTkTUCuaaJjLPQg0oAiCFddWxLJy7mO8CrnZowt+qIQ+p/87q9x7tGSaeqon9dTvSC
	b9UmtE79XGg+iAjGqXKnB7ihKeAcccVrKhVQRAkY2opiO8jY4viey4qrTVl+X3kA1dzH2RBhYjv
	BYfj7zLytqAWtUQ6tc8kJBgXvsHvYfMzN8AXTQflXXRxwzHA5+ZyKob0vj+Cdb5H2uf+pYxEreQ
	zHd92vym//gP8teVKzC1PsCzN0AjG4kDRhkUBKrsH6MqlidkxIdLxrYmYDElk27nnTvXw3toFkC
	9ebb8A5jVXLxxnXjQ/yQkyX68kLQgxz0JsE5xV8wgDmnJrqU3WVQrzsR7MRwRMMKIS6DCdK0rG4
	RMoch7bFM6ptqmINuK319F/Ce5zHH0vp/0Km5comgMqIbSe8uttYVIUYxNLDqQFAkl1Ho6aq10h
	092IVS/7T8I88JkU3S2WAfRIaws9mQBm66ozBYuPKQCg/04rlfOW17JAfoV7RYpp9NE2PZwU6Hv
	MmT2XNvNyPO3Ih9dWOe8/gaaIQzy4ClySnCWhxv06ehZtdMq5NuI9EVSlTIyXKytvN9T+Z0EszF
	0NbSrI77KDUkL9Ek/wO/5MnpmlQ/iHu+TnS0IQZQe+EqjNPsiLLDMY9PbpNjcM7c0InABCy9XVc
	2FAR5l5XeITzs+tISBlwwJVw/9Suw5ATSIyvvoL6Gde
X-Received: by 2002:a05:690c:c4e5:b0:8b4:e4b5:485 with SMTP id 00721157ae682-8b724f169d3mr2029747b3.32.1796670390374;
        Mon, 07 Dec 2026 11:06:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm49872287b3.8.2026.12.07.11.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:29 -0800 (PST)
Date: Mon, 07 Dec 2026 11:06:28 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org,
	sashiko-bot@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
	share one reader
In-Reply-To: <9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
References: <cover.1796349991.git.chris@chrisdown.name>
	<4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
	<9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
Message-ID: <axcDtICQv-P57oKY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 3678A12000C
X-Stat-Signature: frp4ihfttut4zpwk97qjd3ah9kwfudff
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796670391-159598
X-HE-Meta: U2FsdGVkX1/ky6O3EONH8uCCEHa8JDljPNgIDrCKKtDVJZr0Fc9yQkj2sRDKjj7jEtEvRBAlWcteH1xO4B4oQNfqUYr8r+OEqe03QKVhlMl8k/yUSVQQutdh5H2J+xKM04B26IFzZezYrQRrVbhaDIgbfZyfgiqQFlilBI8lNZ9vNOlKSkcWPonF7Bidf7kQDc2wyBgQLO/pnnJ+VHgxhzUN4GfvUWSEcnySitZ7t28A7xJ4EewXz6QXFUPC65KTxTmZx3wWwNLxc0XQRGY6fI05a6yJUlE8a8G9A+KoE1mSfD2yOhbn9h8ol9RaJAHoTCjErFFAcB97jUiWVkc8WKg35fLF0+Q6SFj0Hk7opsNvnNriQpurTKa7GAGMbSV9uvhr4jr9tKuh6Uil69KpP+JoNgasDFOV/Tpi8IIt0HMLEEPAETQ/AmAgsTsjPRA72s8eS5u8aq/9Z3dZ8l3QfLLQnJu5o4dhrXisuPU4CJ7AQlkBLd80GdkiQusJ2o5p6BojwPuKYolt7qig+1VseqJYeGRERzkKfN2kbS+aMZ2W5CvlKwH0fxtWvw4lWN5O1LV0RnlX5lWpB1TdLFcmEwL8HeypEQeccPi5pGxVI1hCjJD3TgnzuwGqZoU+K3xozbZl+u9uvMV7tAQm7dAZdA91pdcxk7hxGRdqVq0rbqn6TrluAKbeYXisovdZx71Dvye0C9NSBJt6J1+oKK5cUusbA3nhAzK/JwuVV12nNPZsyE/8XeLAD33KTUCTjGcv4Xe6hfEOzdoEAhDO2UJeqlYPAabsiaSBA9lceNXa/mK1hxDAz+oz0ZGzZGUhDFU1RWNfssYTeDxpukimY651/lFFc8xQ5JE2p0dVMvmCLCYpM71IyifAKu5VHjG6OdMKcukgVONUhbiUSn3g960oeCiYbDU7SOzqXho8Z4tsyYn6leJBFBOjgkSy6A4njzrggUXNSBJvp0mrsf+C2gH
 33E3QmS4
 pZJncKaj2Kc4nyrDgI6iqQB3XgAyyYxySdaQG5mecV2WgQiV0GMhg0r0ZXS3ycmW8ZROJU9g6jE0GKiDWcumpEsUFPE9GPWX1yr9drbQGxy/3aJdekzNAx/Jl62Ws0rfZ2bfgX3t9ZJihfZ9smEVaCZJcA4eIYy2Hq1W0kjZraSE+wEteDwX1GhvfRDnb7OA0BTU2M2xbf/bcuB1HJn9h8gBeZK3Me0aaswTlJ3DNtRshHu6z8xJzsk8/ks5AiGk8L56tCJeEUNlkN5ViP4VRXWSbwEAdW8e19BzdYEIMj6DtE8ZVbcGfkVUr96crJKPLku3ybJJOM4h9K00cmG7hlKsOVVStEWZyfmKiPW0j6GwU0Yf3QgCfRIVFULLc95Y4zku6sixh1zPccgXmFVHNxON+kVwY9MuwEKy8d20pODJG6XSEooT/BgBKDOwW1vdTxWMRz2GicA5dHqJA7+2U6c/2ynPYTa+yXXj/YWxWwc6jhwReA6u+8J8Y6Ks32m3WwaCnVHlipgw02vvbWudo1qMqyJ5QSKXWds5DA2aS6ebVHwZI5dr4Z+FZzbv68ShvdI7PfHMaSBBecu0z8tK8rTjZah7UbptdZsJ1kd8yXxWCBbZfrzExq9ZYqgxB159+BDH74NtUTkD8R/Hv/ANdILJM3nnc/dA0eDvVLN+lkPiO/oRt63DGGk7yrJCLAH6gRK1y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for picking up 1 and 2, much appreciated. That sounds good to me,
I'm happy for patch 3 to wait until it has had more review. Would you like
me to resend it as standalone then?

Thanks!

Chris

