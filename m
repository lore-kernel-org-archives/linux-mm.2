Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC46F606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tA3f3Tey
Received: by kanga.kvack.org (Postfix)
	id 4A6246B05B3; Sun,  6 Dec 2026 17:33:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47D6D6B05B6; Sun,  6 Dec 2026 17:33:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36CF46B05B7; Sun,  6 Dec 2026 17:33:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 107EC6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:33:58 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 88367160846
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:33:57 +0000 (UTC)
X-FDA: 85515012114.17.1AA4DAF
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf02.hostedemail.com (Postfix) with ESMTP id A5FE780007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:33:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tA3f3Tey;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596435;
	b=DUf76+GfHQHnEOKMLXhY4wPvGvqtmX1Z6xTjqJfz8iHYB7SylFy4/gIaOTojzORlX54Rc6
	wsjjvWrNoSHyxW2nSf9Fm5hEK55M85MnjJcYs8tJdzHQrl9jA2LgUUbsM3A6KV0lmxMdz6
	g2rzUnCwlMF7T39CONN+Z992PnNu7ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
	b=YWtpHX9hPw8X958pJl8Pe9AGMzpqaL21KMSSVfxqkk1dXJWJVpxIIimFGkldw/JnYTVBMK
	0OWLIHSeDxKjGIiQ3NcNRSfH30aCOafLiXDmJ+U+AIrs1b+XelabpqzXYYXJa/TkQah8d3
	4i69SwoGFJnCqQ8IxxCsqhQiz4O5ATc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tA3f3Tey;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so22785287b3.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 14:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596435; x=1797201235; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=tA3f3TeyddnP6k8tdAxM4Z/Ui5UGCmc1ZWElGmtYCbvD57rM+nj9+2BRmMcOc5y/nk
         kxqg+3AOy70sZFuedyWF3o/sekk9gFcChQ0xyBZ1MAwX0uIakHWZAZbghtWAHZuVw6Rr
         y82Q/UL0buYhzAQx0uht/ybeTLTZpIfhgx7L8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596435; x=1797201235;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=dQ+BziTrJ3txYf5uou3RuUdfKYP/fFZ5RO3EQBah7yusmze3WchrUoLU6DmpFLBNJp
         9XEfBKcydYssHRFEOxeBFaqWLH1d0oNnfZ6pspl/XMnNc7AiqTiyFOn05YUhbq/vj5SN
         5/sCjugXqiVVnerFzF/0Wniy8+84ibKHEt7ol/dmaddVfjGMqk3YaT0nLjYCxmYnCuKl
         TSYV+V5/dWUSI8GbAor/YbIT+rXEHY9NYnBOUK3ZlAMPYQGI9ouSZqQxIN2HPgUgI+Jp
         1qVFWAlyTWIu6+HnyN8gb2rRT5WGA+54FFuN5ukiD2XCPSd9dNdNv00nikPoFsc7NH0o
         MzNA==
X-Forwarded-Encrypted: i=1; AL+hErFCbt9cCVTbAapBioJ6pey7SeeeVgjl5u89TkZC65ID0RSXrtWYgj2qQX0/CA1stEyESMmo8IHLcA==@kvack.org
X-Gm-Message-State: AB4q+uEfBWHZsWHtigKVmogBw8ayX558LAYoB7d5BmUZy8pJsYNkRu2E
	4wfHVuZM59GD8waS94hS0OD7ODKMRWZN8Td/dqS/KRdp35UlcS+Y5xny+A2xWMk1MIk=
X-Gm-Gg: AZFdTZeAo5Bz+QQoTNnG1QZfEn5mOJB8fVtJwLqo1cXR7P7mU+QUUe4Owv1ejltlfQ1
	uZkUOKrZ0NybBFxdACmO6uog9+SiXuOv3lmLigEOeeCBVSaWpHTSLO89FVkYOfrjNaZX3MUhRvB
	cm0yOXATU31oiBrZWV4LJqyT7YJR5UIyg5FI/bZrCPXdrGqKGCF83xrtcj+kjKR934wC4oyL7HM
	LaHLgT2ISXz3NU6eI1enCyE6XEFrorKDoZyrhGcNoW0ELxYmMewDCkjsdSDZwNhI+ga5/lSVY92
	7u6w2mkopplEYGMvTnQF0a5jwqyHGWYv4bBJgMJa4O8+sQJrApSJ6pLIsls8+Wjh0O0QPEEFRNZ
	AMSVZ+sAglups4balBzZIrBP44lCIds5yTGNd/VzUiS6EdQaOhcB3ipGmzOstIYrwH1k+jtlmav
	9EjwrskvUMVzCYR8qelpOtLCbUctpj7/YgpJnEYVVm5xwZQyCAilsakT3KRkl6KpC21z8/xdBe0
	QdneXQRlAeoDdMT7Inzdw57Mg9g9w79yFXMkC6CB9AzwPVnuS++mePPG6xfAoMUxhAdCAs7Mq91
	4ozLaVEEvAe1mr9/KCjG1nNyKD+rFVdE88nYG5pB+jK2gNrgB2evvG4j2/9WkupWRiuXpxqEV+E
	ybUsjNPJdD6wG5T1KbSiXMN4yx/lGUNjqksAQdDoqZUicjwPPynajQECdTfVu8Dq/GGyIQ13n4P
	4SSqzxGdxIGMuUERuYcnf4aEO+KOjW8viJBMRwv1npJpV92tb0W4/X/WabuNn7daRUZoOzDzoNt
	deeusqUJ0A0eyL1F9/1vaM=
X-Received: by 2002:a05:690c:3391:b0:8b3:8d8:e997 with SMTP id 00721157ae682-8b660d7ad20mr36366847b3.81.1796596434911;
        Sun, 06 Dec 2026 14:33:54 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm37595697b3.4.2026.12.06.14.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:53 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
	<20261204173929.2355221-2-hannes@cmpxchg.org>
Message-ID: <axXiz0f-iq6HvQXU@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A5FE780007
X-Rspam-User:
X-Stat-Signature: txft6jkeawnmrd5fsara9boronoh5ijz
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796596435-260077
X-HE-Meta: U2FsdGVkX1+t5IapyGcLhkANzIsnoACgdQCXdd28HEsk8m7SAkTa84l7htpFrgeAnQ+pOPKoF/f/aqyo+ymiF2xDOQsaNePaYiotFCPTw/0DL023bPuzyI3ZTJgy3+N4dyb9cCoyfG2/AjSSHI7WEUmz8EVeCzw/+v66ENkGJk4P/pKyt6fkvAdIn8NKB+wiAPJxV48hDQ+JFks6cZeEqxyU4OqnhZnFkBO8YqHTA68rwTfercafdfnGTS3SeskIm66/G45vr3PBgiS1E6YgV21tG+OEMp1PR3uP31gnVNk6a6B2wf13CnkSpBvB6Dd4kMKr3b9WxBcJLWOacEP274eHr1A6z/Q/nFJ1mFBL2RwTOPN65FLfMjKfEFmgFmOoyF4z9ywkO+Vn6LSCeye1hYqD/3PAhS0D5pE4XYJ5g5AtZlqqdbE74habrGmX439Pbqe3Ziuvw6Eh3d8LMj40oywdOkuXH1YfDSydjXMTk+ffO3pO3j78zXdiXiHYoEssjduLZWqys9lCCsKzRTPAdhI+644Z673PNycVN7Vbe1kpyaL1Q7wYfQeclb9URCFCTfMA9K2bOpo15sq3MveuR/mpcy6b2VBzryJN9OlI6Dts/UfN4nJT1o8aRAZpZu4gr1uTyR4dbUvkKAPwJAMY+FvC4IXW3egde4bYVVewLOy0cze0B07z4u5L5kjumIrtqMZ4AhqWawwJg6k+13UskGO/VVrXYvbOcvFu/FSmdxa8ttgmBWQsVKtvCbHR9vWBOcP6WhxvfPAd75QGLcLWTHReRP1rz7i9lTVWe8QkrTtwLwKiNxsYfObyGd8pLIIpCH+5QcQ/CalTG1fkvEM46W77oLAR/fQ9p2OjCTMCWdYlv2UvT61AngK7L2IKexPWotYEVAr54S8lAWpaqllFCpYt+heskj8GWjDotWSVwaKjk0aCQn2QjWrRJyePiAegz3neKLzfiWBGDnGGabv
 gVQdBaca
 5S1IhtVUAtVh5umff4ppXHTRwUNr7HsBeypcaZ4/7JZVe+vmai4z7aeZGpSlvY3KIX/x1XQvd44twpc66WvIg5h3u3eCEVbLrNbF2vKoz93l6h37bdyZPvQnWJcOATvgWpdIplaNiRkPE/XWpNQW5dNYJpZmZPEwfr+sFBGOIpoYoLrrLKSGwbbLp336Iap/K+no0yMKk6Ab8wG8U/i3YR+7HoSiyNno8FafgEPSXLgkw8xT9+WBk4NtIY4k/psE2zMvNC67pmUE24hjUu+1ZTd1WaKnw1iyc55n/umLUWmOvk0NHDvWV5NlzAxTTf/wfcygiBF3k3slkMqUS4H0k552CX4Ek2k0gHnJjDw8RO8CaKyL+UFd8hGTBE0qwLtbt5IFLCgr5KpcHEabS3c6fzR1JVasLAOozXEZJGVTLR0xV3CvlJm0w4pxfYCxcYvzzHPXx/8IbZUOz1Htx4XLBRv/owb25a8NctUDiAa8qgX7FWvP+zmVrfTYq58KGzDiHvBbvH+eCIXr87RrRaHTJ03jdbj57ia2Jmu5+kpLgJFIettJ8EyFAA+5xK9f6eJcGh2fywY22WMGiqMLGoWpO6ESJ44flcxISTS7ag7Je/BQeh80ZVc9YSK743HFIjsRI8ayoFawlFVz2ClJ4dtwXrWXUGSxyHVDWFIqdLr/ZWgZxRjEagUVoRJpptXby9a1pBTXvPYpFKtf7SHGnvy1yW2GSHw2TNH/M+SxN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've also tested this and it works nicely, so:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

