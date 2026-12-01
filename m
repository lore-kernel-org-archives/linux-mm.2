Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8586D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru3UxIE3
Received: by kanga.kvack.org (Postfix)
	id 27AE96B00EF; Tue,  1 Dec 2026 04:42:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22B8E6B05B1; Tue,  1 Dec 2026 04:42:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 141126B05BA; Tue,  1 Dec 2026 04:42:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E10D16B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:42:49 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 619A0120DA7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:42:49 +0000 (UTC)
X-FDA: 85494924858.30.7D9973C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id A2815A0006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:42:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ru3UxIE3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118167;
	b=4hhSWJl9UoPDx8XKTolJgneX3qj7IaKah1f4qv/GzDl8cElXidXVE7DFGBM2z87syArJMo
	zkCs1HQm1M5LPKN6sQ2+pzlxlV83aUWMv/donQ6qcohAZNUgpxcX5eEVCQZGXda+SBqjhM
	yc987zHtKXWh60MqLYUhrvVtfuAkfiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MLrN1MaGIDuy9+1k7TYgo9f25GDudLRTiS+AYYll0WA=;
	b=ECLcjqJhTup+3hiZm9PKDMpgpgcGO2nJCBAIA/Pe6o8KuK2F8Uqyfl2gyD4pHAy5dMkOjo
	giRP6uYkYy1WW1yrdSrtF0nokTNOHeO5kDx5nUrE/GQxYnKy6rjZSUBcoXnFbWWIA0/kpO
	hUOVJKtvw2whiFyLdMNl2ucFEzmtTLM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ru3UxIE3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7B5441706;
	Tue,  1 Dec 2026 09:42:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5B61F0089A;
	Tue,  1 Dec 2026 09:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118166;
	bh=MLrN1MaGIDuy9+1k7TYgo9f25GDudLRTiS+AYYll0WA=;
	h=From:Date:Subject:To:Cc;
	b=Ru3UxIE3t4xNr0HlRnsicDrKBVFz0tpNl8XJ0KmEtn25SL8t6rgDRjB1PHlgi6JCs
	 5C8u4HkwLtQXttgDtnl7Zg8jSVdGpMSEYBql/N9Y7SWCGzyv7KAUvolDVnWQZMry/x
	 K/BfOdcu0/3+ZPQmY/ni+0EyRU7gOFNac8qsaeS5yxha18NeyBZLM9rXY0516O8bk4
	 axmPH0crNbPByqjoD3Lk6BjqvArF0XsWDvB90txZeKBvDsqQ1+AT2jW4pZXbqqJvbC
	 QbkHlcU3Y+YUuUCq0N4VwRqCmAbwqwJk9BtWuKuPChEl2Zur6Ewy6Xev0bRw7qUoEn
	 pm1F/71BYsKMA==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 01 Dec 2026 10:42:23 +0100
Subject: [PATCH] MAINTAINERS: add David to top-level MM entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-work-maintainers-mm-v1-1-c54e8c59ec7d@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MzQ7CIBCEX6XZs0tosU30VUwPgItdDdSw9Sdp+
 u6CXjzM4ZvMfCsIZSaBY7NCpicLz6lAu2vATzZdCPlcGDrdDW1rNL7mfMNoOS0llAVjxKEnQ/1
 eh2AOUJ73TIHfX+tp/LE83JX8UlV14awQumyTn2pVpepPqmJUdQLb9gEVE8JnogAAAA==
X-Change-ID: 20261130-work-maintainers-mm-65e3e540ff39
To: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=brauner@kernel.org;
 h=from:subject:message-id; bh=8gTr8m6glUD7LxXEtZs4+t7u3kEhnRLi8Z8SBvjp6I0=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzTesPPiC5pWOpT6yn3Z1l51edPXfFJuKk4gLOX0HPf
 qkbniw17ihlYRDjYpAVU2RxaDcJl1vOU7HZKFMDZg4rE8gQBi5OAZiIqCcjwzqlr++6boQ0i36e
 zBzrZdjg9IWVvXu/360Oh3m9XWKvwxgZfu+QvKWlsbS26nqmnolnsoT/uezitoueahzHz+Vs0td
 jAgA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 9c1uupqcajocchcg1tzfpj1d93aekg7t
X-Rspamd-Queue-Id: A2815A0006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796118167-25101
X-HE-Meta: U2FsdGVkX1+VZj/ZTwgPUNjhjj73fFrW5a3zC1/IPK8nZmoJbyWKEOyZbLjrufqQBi0K7BwaL63xl6cFFektCiPd8osk/A+WsA2IH/s94ZSLuc69CZ7jFviwNu6jyFzeuz6os/eT4BfTlLBxbkKU0DqOAROeq7Xz88xzUlA/x/nwOBgUA9xDmBV8jueVUeZDyS8Sp86LvhipCApHe0BT1oK2fMSXnDnA6+ebVk9QBur301EurCCdC0Xg4uLteZpEDirkCp5xa01RB1zJkLPobpGowGRBP8L2V+goBEIrJyNgx1qPSQosRGrgZhWd9sHlgv/fAfzUw6nXx06FBLOXEgNtZCLKfUlVsRBkiS66nGH14Sa3db9yIc37ZkPpHj5pXhIueqdkY6JE2ztyBXiY4Z5bLpLFQvD9KMFsHKWt1uPGNE/0it6CthQG5plT0nBVzozVB3jqrvf0sueiBGD/TQ04RwlkoLtzsycgMYwPLQRuwMCuMnB2y6R5skeGfJgEJbh/QsbHDYkWODUbXurk2TCWWmnhvQwD7v26IHRlI/CLQauSf0JhPO/wypuDLHm6EuSXA9k70dXV9Oh6p7lPqDfMepJkKiACyVA2GL+3BMZl9eICu9EoYmHwUoi0b2WSVfcf0kYKiw81bchxcJMPxu3tH2AZiYUzmt6z6/OoIX4YuWG5CGWoe+e+kXGviVoUFf6HoNS9stlVxMnwU9hZ0rdKe8itNWi9zqqn2bd22tqG7SkUCcgdT1ZgSSNKem4nx+GhbKzhYcorIWfY6Dd3A7sozUlrv4tnjA8AvmY9cHz6DlcyR5ysSbgtsFN5dvvCK2wXoTDZPMm00aIomXf7z9q1mZa5gZAUJU4vmizxz3Y9Iqdx9LY5r6NHosLT+pmRC6WZ+eqYorFpWWmZvbYtd9IPQKYFTVHANF2LWotTtXDKEk5rvutrDUHMmYCXML2SE4nT3N//T7K8u2Y152c
 tsaV9KN7
 iCh8iucEl/+6nGniZkNRJQQzuK0DjntEWOTDZU1BcXDzFxEsO/KstUfjDHFM+sOoZyvTvBgEfN/3/rIl6ewUjOQkrObmHmeILeZvU5ryphWImYpQRv5/2vPey887kJUPnd55XD8l+IzXLTJPv1h52S+kmqxBxOxgI84lt3QUSdPJHzXPrBwBmDIBPqnP1nsDT+2F3yKlTbGhjpW/KJAiIaOMhuIgIQDRHSU8mgSvXYTvjQskzcG6luOrUqtXOCm6/xrvl/OJBZTWoivzjCQHRsorZ1Skb/fYdhN8y/9xhslz9yi2iiU/KVpVqc6L/icZN0cxk9wQ1E8LTsKdgyeNDZPnyg5nmakvomYUYlAI4WjMd0gnLcBtRKt1AR+pwnDAfW8+z/tMWy7W7Tac5rDzoFbi06s/UEJ8QO/mu8An88siWGICc0Fp4q7DR+02I3A6Eh55Kwif/6KVj3cfsDoohI0HHQ2KrQbpy4ckF5h+jXsv4aqQbT165NO2S9+J+es/4FM8KelgNQDCCdJANNVqenjpPX27rpVNkBsU2wyaAS+zoI6ek3TU8tw+50aCJyOlznsvzCwrpn3nOtQnZR/Fls+walussqSum1k9FyMyWcHrsNdOrwU3wkuS9aPwkxLjIDllgfWALMsQTugc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm not sure but it seems to me that David is missing from the actual
overall MEMORY MANAGEMENT entry? And his tree as well? I realized this
trying to figure out why my Cc list keeps not adding him. So let's just
add him to the actual entry.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b80..4bf86d15141d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17464,11 +17464,13 @@ F:	drivers/devfreq/tegra30-devfreq.c
 
 MEMORY MANAGEMENT
 M:	Andrew Morton <akpm@linux-foundation.org>
+M:	David Hildenbrand <david@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 W:	http://www.linux-mm.org
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
 T:	quilt git://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
 F:	mm/
 F:	tools/mm/
 

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261130-work-maintainers-mm-65e3e540ff39


